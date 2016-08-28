From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc can't be built on darwin
Date: Sun, 28 Aug 2016 08:45:42 +0000
Message-ID: <18048.c242963546@nixpkgs.nixlore.dev>
In-Reply-To: <18048@nixpkgs.nixlore.dev>
References: <18048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18048#issuecomment-242963546
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's `assert stdenv.cc.isGNU;`. Why do you think `glibc` should work on Darwin?
