From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Sun, 02 Mar 2014 21:11:03 +0000
Message-ID: <1868.c36467016@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-36467016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's a service-type library, so it should be configured in configuration.nix and searched-for in `/run/current-system/sw/lib/` (which probably glibc doesn't do yet).
