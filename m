From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC-8.0.1: Loading temp shared object failed
Date: Wed, 14 Sep 2016 11:20:42 +0000
Message-ID: <18558.c246982270@nixpkgs.nixlore.dev>
In-Reply-To: <18558@nixpkgs.nixlore.dev>
References: <18558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18558#issuecomment-246982270
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@basvandijk, could you try on ba50fd7 (everything will be in cache: http://hydra.nixos.org/eval/1288646)

Fails = it has nothing to do with hardening/binutils upgrade and is more likely do to glibc upgrade
