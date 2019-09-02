From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `biber` fails to build after perl update
Date: Mon, 02 Sep 2019 07:56:22 +0000
Message-ID: <67903.c527043817@nixpkgs.nixlore.dev>
In-Reply-To: <67903@nixpkgs.nixlore.dev>
References: <67903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67903#issuecomment-527043817
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to upgrade biber to 2.12 (and biblatex 3.13, which needs to be upgraded at the same time), but the errors during testing didn't disappear.

I `fetchpatch`-ed the archlinux patches and opened #67926.
