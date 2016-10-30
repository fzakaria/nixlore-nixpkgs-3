From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't work for setting separateDebugInfo
Date: Sun, 30 Oct 2016 16:06:01 +0000
Message-ID: <10721.c257160052@nixpkgs.nixlore.dev>
In-Reply-To: <10721@nixpkgs.nixlore.dev>
References: <10721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10721#issuecomment-257160052
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should amend the documentation to use `overrideAttrs`; https://nixos.org/nixos/manual/options.html#opt-environment.enableDebugInfo and maybe some other place(s).
