From: "mebubo" <mebubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3 B+ doesn't boot on kernel 5.4.23
Date: Tue, 31 Mar 2020 19:21:35 +0000
Message-ID: <82455.c606823556@nixpkgs.nixlore.dev>
In-Reply-To: <82455@nixpkgs.nixlore.dev>
References: <82455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82455#issuecomment-606823556
X-GitHub-Login: mebubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

5.5.13 from the today's nixos-unstable (ae6bdcc5358) doesn't work for me either, hangs at "Starting kernel ..." on my Raspberry 3 B+.

The only usable kernel at the moment is 4.19.113. I have to use it with the nixos-19.09 (6d445f8398d), as it is the only channel where 4.19 is pre-built.
