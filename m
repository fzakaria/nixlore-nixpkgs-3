From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysstat: 12.1.1 -> 12.1.2
Date: Thu, 03 Jan 2019 10:55:57 +0000
Message-ID: <52675.c451111288@nixpkgs.nixlore.dev>
In-Reply-To: <52675@nixpkgs.nixlore.dev>
References: <52675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52675#issuecomment-451111288
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This version adds support for discard I/O statistics to iostat and sar
commands. Discard I/Os have been separated from writes in Linux kernel
4.19.
This version also fixes several important bugs.

> sadf: Fix out of bound reads security issues (CVE-2018-19416 and
CVE-2018-19517) [12.0.3].

Rest of changelog is at:
https://github.com/sysstat/sysstat/blob/master/CHANGES
