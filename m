From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Go does not build
Date: Thu, 13 Jul 2017 20:49:57 +0000
Message-ID: <27357.c315198109@nixpkgs.nixlore.dev>
In-Reply-To: <27357@nixpkgs.nixlore.dev>
References: <27357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27357#issuecomment-315198109
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`./test.bash: line 18: sysctl: command not found` seems to be the first thing to fix. 

Additionally, this software appears to be designed to compile with gcc version 7.

Finally, indeed the kernel version is an issue, which means that a bug would need to be reported upstream that explicitly tests for the kernel behaviour and make it work on the old version and the new version.
