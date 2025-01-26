From: "krzysiek4321" <krzysiek4321@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ease the use of `perf probe`
Date: Sun, 26 Jan 2025 18:10:39 +0000
Message-ID: <66924.c2614533396@nixpkgs.nixlore.dev>
In-Reply-To: <66924@nixpkgs.nixlore.dev>
References: <66924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66924#issuecomment-2614533396
X-GitHub-Login: krzysiek4321
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looked into the issue, and have come up with [this work in progess](https://github.com/krzysiek4321/nixpkgs/commit/a301be824b21851ce312eaf77ea94e700c066006) based on
>  I've then stumbled on https://www.mail-archive.com/nix-commits-bounces@lists.science.uu.nl/msg04507.html that puts vmlinux in a stable path but it doesn't explain how perf looks into that folder

It's dirty now but I'd like to ask for feedback about the direction I'm taking there before cleaning it into a proper pr or multiple. 
@tobim
