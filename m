From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03's nixStable can't be used to build 17.03
Date: Wed, 05 Jul 2017 14:28:07 +0000
Message-ID: <26600.c313119852@nixpkgs.nixlore.dev>
In-Reply-To: <26600@nixpkgs.nixlore.dev>
References: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600#issuecomment-313119852
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat The injected via stdenv approach was also how I envisioned it. 

Let's say I have a program named `sui` which on Debian would have the `suid` bit set in `/usr/bin/sui`. How can I replicate the same end user behaviour for a user named bob on NixOS who could just execute `sui` in their shell before this change? (I can think of some terrible hacks, but I just would like to know how this was envisioned.)
