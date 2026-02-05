## Copyright (C) 2025 User
##
## This program is free software: you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by
## the Free Software Foundation, either version 3 of the License, or
## (at your option) any later version.
##
## This program is distributed in the hope that it will be useful,
## but WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
## GNU General Public License for more details.
##
## You should have received a copy of the GNU General Public License
## along with this program.  If not, see <https://www.gnu.org/licenses/>.

## -*- texinfo -*-
## @deftypefn {} {@var{retval} =} demod (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: User <User@AYALA-DELL>
## Created: 2025-09-21

function [I,Q,dbits] = demod (N0,t,y,samples_per_symbol,fc)
n=N0*randn(size(y));
r=y+n;

I = r.*cos(2*pi*fc*t);  % שורת I
Q = r.*sin(2*pi*fc*t) ;   % שורת Q

% סכימת כל 100 עמודות לכל שורה
I = reshape(I, 100, []);     % עכשיו 100×(n/100)
I = sum(I, 1);               % סכום לכל בלוק → שורה בגודל 1×(n/100)

Q = reshape(Q, 100, []);
Q = sum(Q, 1);

dbits = [I > 0 ; Q>0];

endfunction
