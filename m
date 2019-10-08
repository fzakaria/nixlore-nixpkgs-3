From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone-cli: 0.8.6 -> 1.2.0
Date: Tue, 08 Oct 2019 12:34:21 +0000
Message-ID: <70540.c539491068@nixpkgs.nixlore.dev>
In-Reply-To: <70540@nixpkgs.nixlore.dev>
References: <70540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70540#issuecomment-539491068
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Locally it builds and runs on nixos (help message and basic invocation of subcommands resulting in a normal error because I have no config).

One minor thing I notice is the lack of the proper version number in:
```shell
$ ./results/drone-cli/bin/drone -v
drone version 
```
@kampka any idea why?
