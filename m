From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl-5.16.2: configure fails
Date: Thu, 28 Mar 2013 17:03:34 +0000
Message-ID: <386.c15600710@nixpkgs.nixlore.dev>
In-Reply-To: <386@nixpkgs.nixlore.dev>
References: <386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386#issuecomment-15600710
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I think that it could work if you replace `pkgs/development/interpreters/perl/5.16/no-sys-dirs.patch` by https://gist.github.com/vcunat/5264979

I can't properly test it as I don't have /usr or /lib and moreover the perl's configuration is distro-specific (tries to detect, etc.).
