From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Better documentation for python.buildEnv / virtualenv
Date: Fri, 06 Feb 2015 13:48:35 +0000
Message-ID: <5623.c73238423@nixpkgs.nixlore.dev>
In-Reply-To: <5623@nixpkgs.nixlore.dev>
References: <5623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5623#issuecomment-73238423
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling it's already possible by setting TMPDIR to the local directory before running nix-shell, and then sourcing env-vars ... but I'd need to test that.
