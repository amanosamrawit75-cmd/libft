# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: samano <samano@student.42.fr>              +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/11/17 14:57:58 by samano            #+#    #+#              #
#    Updated: 2025/12/02 16:02:45 by samano           ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME        = libft.a
CC          = cc
CFLAGS      = -Wall -Wextra -Werror
INCLUDES    = -I .
AR          = ar rcs
RM          = rm -f

# ----------------------------- MANDATORY PART -------------------------------- #

SRC = \
src/ft_strlen.c \
src/ft_isalpha.c \
src/ft_isdigit.c \
src/ft_isalnum.c \
src/ft_isascii.c \
src/ft_isprint.c \
src/ft_memset.c \
src/ft_bzero.c \
src/ft_memcpy.c \
src/ft_memmove.c \
src/ft_memchr.c \
src/ft_memcmp.c \
src/ft_toupper.c \
src/ft_tolower.c \
src/ft_strchr.c \
src/ft_strrchr.c \
src/ft_strncmp.c \
src/ft_strlcpy.c \
src/ft_strlcat.c \
src/ft_strnstr.c \
src/ft_atoi.c \
src/ft_calloc.c \
src/ft_strdup.c \
src/ft_substr.c \
src/ft_strjoin.c \
src/ft_strtrim.c \
src/ft_split.c \
src/ft_itoa.c \
src/ft_strmapi.c \
src/ft_striteri.c \
src/ft_putchar_fd.c \
src/ft_putstr_fd.c \
src/ft_putendl_fd.c \
src/ft_putnbr_fd.c

OBJ = $(SRC:.c=.o)

# ------------------------------- BONUS PART ---------------------------------- #

BONUS = \
src/ft_lstnew.c \
src/ft_lstadd_front.c \
src/ft_lstsize.c \
src/ft_lstlast.c \
src/ft_lstadd_back.c \
src/ft_lstdelone.c \
src/ft_lstclear.c \
src/ft_lstiter.c \
src/ft_lstmap.c

OBJ_BONUS = $(BONUS:.c=.o)

# ------------------------------ RULES ---------------------------------------- #

all: $(NAME)

$(NAME): $(OBJ)
	$(AR) $(NAME) $(OBJ)

bonus: $(OBJ) $(OBJ_BONUS)
	$(AR) $(NAME) $(OBJ) $(OBJ_BONUS)

%.o: %.c
	$(CC) $(CFLAGS) $(INCLUDES) -c $< -o $@

clean:
	$(RM) $(OBJ) $(OBJ_BONUS)

fclean: clean
	$(RM) $(NAME)

re: fclean all