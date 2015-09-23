From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: add xz so it can unpack itself
Date: Wed, 23 Sep 2015 14:58:49 +0000
Message-ID: <10019.c142629034@nixpkgs.nixlore.dev>
In-Reply-To: <10019@nixpkgs.nixlore.dev>
References: <10019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10019#issuecomment-142629034
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- You only added `xz` to parameters, but the derivation itself is unaffected.
- Our stdenv does contain `xz` by default (at least on Linux).
