From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shorewall: init at 5.2.3.3
Date: Tue, 23 Jul 2019 14:30:19 +0000
Message-ID: <46131.c514235339@nixpkgs.nixlore.dev>
In-Reply-To: <46131@nixpkgs.nixlore.dev>
References: <46131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46131#issuecomment-514235339
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are there two versions for ipv4/ipv6? I'd think these can be combined into a single package
Just because it's done like this upstream and in Debian, so I tried to follow the same path. But merging the three packages (core, IPv4 and IPv6) would likely simplify the installation (eg. remove the `cp -r -s hack`).
