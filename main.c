/* ************************************************************************** */
/*                                                                            */
/*                                                        :::      ::::::::   */
/*   main.c                                             :+:      :+:    :+:   */
/*                                                    +:+ +:+         +:+     */
/*   By: samano <samano@student.42.fr>              +#+  +:+       +#+        */
/*                                                +#+#+#+#+#+   +#+           */
/*   Created: 2025/11/13 15:36:46 by samano            #+#    #+#             */
/*   Updated: 2025/11/26 13:27:25 by samano           ###   ########.fr       */
/*                                                                            */
/* ************************************************************************** */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "libft.h"

// Delete content for lstclear
static void del_content(void *content)
{
    free(content);
}

// Print content of list
static void print_list(t_list *lst)
{
    while (lst)
    {
        printf("%s -> ", (char *)lst->content);
        lst = lst->next;
    }
    printf("NULL\n");
}

/// striteri function: modifies the string in place
static void iter_upper_list(void *content)
{
    char    *str;
    size_t  i;

    str = (char *)content;
    i = 0;
    while (str[i] != '\0')
    {
        if (str[i] >= 'a' && str[i] <= 'z')
            str[i] = str[i] - 32;
        i++;
    }
}

// strmapi function: returns a NEW string
static char iter_upper_mapi(unsigned int i, char c)
{
    (void)i;
    if (c >= 'a' && c <= 'z')
        return (c - 32);
    return (c);
}

int main(void)
{
    printf("===== Testing ft_strmapi =====\n");
	char *map = ft_strmapi("abcXYZ", iter_upper_mapi);
	printf("Result: %s\n", map);
	free(map);

    printf("\n===== Testing linked list bonus =====\n");

    // Create list
    t_list *a = ft_lstnew(strdup("one"));
    t_list *b = ft_lstnew(strdup("two"));
    t_list *c = ft_lstnew(strdup("three"));

    a->next = b;
    b->next = c;

    printf("Original list:\n");
    print_list(a);

    printf("\nApplying ft_lstiter (to upper):\n");
    ft_lstiter(a, iter_upper_list);
    print_list(a);

    printf("\nClearing list:\n");
    ft_lstclear(&a, del_content);

    if (a == NULL)
        printf("List cleared successfully.\n");
    else
        printf("ERROR clearing list.\n");

    return 0;
}