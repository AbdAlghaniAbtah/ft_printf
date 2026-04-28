# **************************************************************************** #
#                                                                              #
#                                                         :::      ::::::::    #
#    Makefile                                           :+:      :+:    :+:    #
#                                                     +:+ +:+         +:+      #
#    By: aabtah <aabtah@learner.42.tech>            +#+  +:+       +#+         #
#                                                 +#+#+#+#+#+   +#+            #
#    Created: 2025/12/21 12:29:16 by aabtah            #+#    #+#              #
#    Updated: 2025/12/21 12:29:23 by aabtah           ###   ########.fr        #
#                                                                              #
# **************************************************************************** #

NAME = libftprintf.a
CC = gcc
CFLAGS = -Wall -Wextra -Werror

SRCS = ft_printf_hex.c ft_printf_numbers.c ft_printf_utils.c ft_printf.c 

OBJ = $(SRCS:.c=.o)

HEADER = libft.HEADER

all: $(NAME)

$(NAME): $(OBJ)
		ar rc $(NAME) $(OBJ)
		ranlib $(NAME)

%.o: %.c $(HEADER)
		$(CC) $(CFLAGS) -c $< -o $@

clean:
		rm -f $(OBJ)
	
fclean : clean
		rm -f $(NAME)
re: fclean all

.PHONY: all clean fclean re
