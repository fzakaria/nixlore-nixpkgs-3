From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv: perform checks only when evaluating .drv and .out
Date: Sun, 14 Jan 2018 17:51:14 +0000
Message-ID: <33057.c357528850@nixpkgs.nixlore.dev>
In-Reply-To: <33057@nixpkgs.nixlore.dev>
References: <33057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33057#issuecomment-357528850
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A strange thing: this PR (still?) changes the list reported by `nix-env -qa` &ndash; I see e.g. reverse dependencies of insecure packages are added.  EDIT: I can't yet see _why_ this happens; apparently only linux-4.13 modules are in the differences.
