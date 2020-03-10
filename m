From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: update ARM bootstrap tarballs
Date: Tue, 10 Mar 2020 12:42:11 +0000
Message-ID: <82051.c597064975@nixpkgs.nixlore.dev>
In-Reply-To: <82051@nixpkgs.nixlore.dev>
References: <82051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82051#issuecomment-597064975
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see there's now a Hydra machine and [a jobset](https://hydra.nixos.org/jobset/nixpkgs/nixpkgs-unstable-armv7l) for `armv7l` (!)   That verifies bootstrap in there, but apparently much was failed due to out-of-memory killer.
