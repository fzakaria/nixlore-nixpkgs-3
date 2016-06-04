From: "D01B0EB" <D01B0EB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail [Error: the sandbox is not setuid root]
Date: Sat, 04 Jun 2016 22:27:32 +0000
Message-ID: <15970.c223781630@nixpkgs.nixlore.dev>
In-Reply-To: <15970@nixpkgs.nixlore.dev>
References: <15970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15970#issuecomment-223781630
X-GitHub-Login: D01B0EB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried
`firejail --noprofile leafpad`
Parent pid 1526, child pid 1527
Error: invalid /etc/pulse/client.conf file
Error: cannot establish communication with the parent, exiting...

It crashes immediately with any programs(with or without profile)
I also tried skype, firefox, thunar, leafpad,chromium..
