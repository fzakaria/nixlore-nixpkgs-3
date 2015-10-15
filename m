From: "fps" <fps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ardour: 4.2 -> 4.4
Date: Thu, 15 Oct 2015 23:41:45 +0000
Message-ID: <10408.c148552723@nixpkgs.nixlore.dev>
In-Reply-To: <10408@nixpkgs.nixlore.dev>
References: <10408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10408#issuecomment-148552723
X-GitHub-Login: fps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<pre>
=== The build failed due to running out of memory:
[33743640.549934] Out of memory in UB 221814591: OOM killed process 147 (upstart-udev-br) score 0 vm:17180kB, rss:236kB, swap:212kB
[33743640.561939] Out of memory in UB 221814591: OOM killed process 355 (rs:main Q:Reg) score 0 vm:177696kB, rss:1044kB, swap:216kB
[33743640.564221] Out of memory in UB 221814591: OOM killed process 268 (upstart-socket-) score 0 vm:15136kB, rss:136kB, swap:192kB
[33743640.567144] Out of memory in UB 221814591: OOM killed process 412 (mysqld) score 0 vm:974428kB, rss:8292kB, swap:99148kB
[33743641.495877] Out of memory in UB 221814591: OOM killed process 388 (cron) score 0 vm:19060kB, rss:436kB, swap:200kB
[33743641.521654] Out of memory in UB 221814591: OOM killed process 7439 (cc1plus) score 0 vm:300996kB, rss:273744kB, swap:0kB
[33743641.878541] Out of memory in UB 221814591: OOM killed process 7763 (upstart-udev-br) score 0 vm:17180kB, rss:528kB, swap:0kB
[33743641.885893] Out of memory in UB 221814591: OOM killed process 7770 (sh) score 0 vm:4348kB, rss:672kB, swap:0kB
[33743641.888437] Out of memory in UB 221814591: OOM killed process 7776 (upstart-socket-) score 0 vm:15136kB, rss:548kB, swap:0kB
[33743641.890872] Out of memory in UB 221814591: OOM killed process 7778 (rsyslogd) score 0 vm:17228kB, rss:388kB, swap:0kB
[33743641.892503] Out of memory in UB 221814591: OOM killed process 7779 (sleep) score 0 vm:4252kB, rss:528kB, swap:0kB
[33743641.898954] Out of memory in UB 221814591: OOM killed process 7769 (mysqld) score 0 vm:407672kB, rss:24628kB, swap:0kB
[33743641.963060] Out of memory in UB 221814591: OOM killed process 7786 (mysqld) score 0 vm:122744kB, rss:8000kB, swap:0kB
[33743641.973356] Out of memory in UB 221814591: OOM killed process 7790 (sh) score 0 vm:4272kB, rss:356kB, swap:0kB
[33743641.979895] Out of memory in UB 221814591: OOM killed process 7550 (cc1plus) score 0 vm:131580kB, rss:99240kB, swap:0kB
[33743642.215576] Out of memory in UB 221814591: OOM killed process 7463 (cc1plus) score 0 vm:127308kB, rss:92176kB, swap:2364kB
[33743643.167760] Out of memory in UB 221814591: OOM killed process 7510 (cc1plus) score 0 vm:131432kB, rss:99176kB, swap:392kB
=== Please disregard the result of this Travis build.
</pre>
