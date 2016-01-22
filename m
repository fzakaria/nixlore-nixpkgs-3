From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Noisy user profile changes, Use of uninitialized value $prevPriority
Date: Fri, 22 Jan 2016 15:02:22 +0000
Message-ID: <12541.c173943211@nixpkgs.nixlore.dev>
In-Reply-To: <12541@nixpkgs.nixlore.dev>
References: <12541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12541#issuecomment-173943211
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I right to assume that buildenv.pl comes from https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/builder.pl ?

No, `nix-env` uses its own buildenv.pl (in nix tree). They're forked, or more precisely not much synced but not much different, probably.
