From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add system.unsafeOverrides to quick replace system dependencies
Date: Thu, 05 Jun 2014 20:58:16 +0000
Message-ID: <2837.c45273938@nixpkgs.nixlore.dev>
In-Reply-To: <2837@nixpkgs.nixlore.dev>
References: <2837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45273938
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A nix-env -u '*' is fine as long as the unsafe override is taken account.
Ok so, if this change is fine for you I'm going to merge :)

On Thu, Jun 5, 2014 at 10:43 PM, Vladimír Čunát notifications@github.com
wrote:

> Not without any nontrivial changes in nix-env, I think. You would have to
> "reinstall" everything.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/2837#issuecomment-45271994.

## 

www.debian.org - The Universal Operating System
