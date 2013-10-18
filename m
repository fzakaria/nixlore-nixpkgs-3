From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: refactor package and add nixos service
Date: Fri, 18 Oct 2013 23:48:43 +0000
Message-ID: <1090.c26638007@nixpkgs.nixlore.dev>
In-Reply-To: <1090@nixpkgs.nixlore.dev>
References: <1090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1090#issuecomment-26638007
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker good advice, will do.

@bjornfor I'll fix the problem with missing munin user. For the second part, it means your cron doesn't find any plugins on munin-node.

Most common problem is that hostname on munin-node and hostname on cron won't match. What did you specify as `munin-cron.hosts` and whats the output of `telnet localhost 4949`
