.qi.import`event

.cron.try:$[system"e";{z;(1b;x@y;"")};.qi.try]
.cron.jobs:1!flip`func`start`period`lastRun`nextRun`error!"spnpp*"$\:()
.cron.add:{[func;start;period] `.cron.jobs upsert(func;.z.p^start;p;0Np;start+p:"n"$period;"");}
.cron.run1:{[job;now] r:.cron.try[get job;now;{x}];.cron.jobs[job]:e,`lastRun`nextRun`error!(now;$[(p:(e:.cron.jobs job)`period)in 0N 0Wn;0Wp;now+p];r 2)}
.cron.run:{.cron.run1[;x]each exec func from .cron.jobs where nextRun<x;}
.cron.start:{if[not system"t";system"t ",.qi.tostr .conf.QTIMER]}

.event.addhandler[`.z.ts;`.cron.run]
