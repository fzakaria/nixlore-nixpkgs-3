From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ceph: add riscv64-linux support
Date: Mon, 05 Oct 2026 17:20:11 +0000
Message-ID: <560645.c5999499345@nixpkgs.nixlore.dev>
In-Reply-To: <560645@nixpkgs.nixlore.dev>
References: <560645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560645#issuecomment-5999499345
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261005172011.wmiNb9jOFWDJAC99u6LCDnFWdhB7jkkTYsG1Xu1OSiM@z>

It took a while, but 20.2.4 including a variety of fixes (*inline-snapshot*, the gcc update, etc.) have all been merged and hit *nixos-unstable*.
If you could rebase this branch onto *master*, I'll start reviewing it, although it should be noted, neither do I have a RISC-V machine, nor am I familiar with the platform.
For instance I'm not aware whether or not 2abd990c5e4a2695d6966de536bf6fc28ada18fa is an appropriate way to handle the situation.
However I'll try my best to review the changes that I am familiar with of course.

And once again thank you for your contribution!
