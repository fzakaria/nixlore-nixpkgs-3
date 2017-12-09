From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CrashPlan service unable to backup
Date: Sat, 09 Dec 2017 18:55:32 +0000
Message-ID: <32401.c350497905@nixpkgs.nixlore.dev>
In-Reply-To: <32401@nixpkgs.nixlore.dev>
References: <32401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32401#issuecomment-350497905
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing an expression now, it seems to be working, if anyone is interested it can be found at [this branch](https://github.com/xvapx/nixpkgs/tree/crashplan-small-business).
It needs to be run by a user able to write to /usr/local and a bunch of open TCP ports, which can be found [here](https://support.code42.com/Administrator/6/Planning_And_Installing/TCP_and_UDP_ports_used_by_the_Code42_platform).
I'm planning to test it a little, fix some minor details, and add some options to the service, and then i'll make a PR.
