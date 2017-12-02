From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats2: 0.3.0 -> 0.3.7
Date: Sat, 02 Dec 2017 03:11:15 +0000
Message-ID: <32189.c348663714@nixpkgs.nixlore.dev>
In-Reply-To: <32189@nixpkgs.nixlore.dev>
References: <32189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32189#issuecomment-348663714
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I don't know if everyone would want to use the same gcc version but as it is now invoking `nix-shell -p ats2` and running `patscc example.dats` results in the error `sh: gcc: command not found` which is obviously not desired.
