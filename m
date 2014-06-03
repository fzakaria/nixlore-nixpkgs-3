From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] Stdenv updates
Date: Tue, 03 Jun 2014 12:27:21 +0000
Message-ID: <2798.c44957720@nixpkgs.nixlore.dev>
In-Reply-To: <2798@nixpkgs.nixlore.dev>
References: <2798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-44957720
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vladimír Čunát notifications@github.com writes:

> Yes, it would certainly be better in the central repo. And it _was_ there for a very long time, until recently when it was agreed to cancel it :-) I can easily create it (next time), only I can't create/modify hydra.nixos.org jobsets.

I don't think anyone implies recreating the old merged-once-a-year,
over-100-big-changes stdenv-updates branch.

I believe we wanted short-lived single-purpose branches, like a glibc
upgrade or a new gcc. When possible, new versions should be added to
master (without switching the default), while using a feature-branch to
switch the default and stabilize things.

Combining stuff (staging) to offload hydra should be short bursts too (1
week?). 

So the agreement was about _how_ we want to upgrade stuff in
stdenv, not so much where a branch lives.

> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/2798#issuecomment-44940681
