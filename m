From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc can't be built on darwin
Date: Sun, 28 Aug 2016 08:48:33 +0000
Message-ID: <18048.c242963664@nixpkgs.nixlore.dev>
In-Reply-To: <18048@nixpkgs.nixlore.dev>
References: <18048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18048#issuecomment-242963664
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak: you should use `nix-shell -p libiconv` instead. That one is redirected to glibc on GNU platforms and e.g. to `darwin.libiconv` in your case.
