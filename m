From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installation of "hello" fails on Raspberry Pi
Date: Sun, 15 Nov 2015 21:29:06 +0000
Message-ID: <11018.c156855998@nixpkgs.nixlore.dev>
In-Reply-To: <11018@nixpkgs.nixlore.dev>
References: <11018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11018#issuecomment-156855998
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-env -i will consume ~300mb of ram, and that causes an OOM on my pi's

the solution is to always use -iA and the full attribute path
