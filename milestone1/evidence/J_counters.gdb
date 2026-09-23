break sys_exec
commands
silent
set $c0 = $cycle
set $i0 = $instret
printf "EXEC  c0=%llu  i0=%llu\n", $c0, $i0
continue
end
break sys_exit
commands
silent
set $c1 = $cycle
set $i1 = $instret
printf "EXIT  cycles=%llu  instret=%llu\n", $c1 - $c0, $i1 - $i0
continue
end
