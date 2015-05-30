From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild causes (Curl error 60) in download-from-binary-cache.pl
Date: Sat, 30 May 2015 18:21:07 +0000
Message-ID: <8070.c107073854@nixpkgs.nixlore.dev>
In-Reply-To: <8070@nixpkgs.nixlore.dev>
References: <8070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8070#issuecomment-107073854
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that is the cause, as `fetchurl` uses curl with `--insecure`, so I assume no certificates are needed at all.
