From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-toshiba-estudio: init at 7.51
Date: Thu, 06 Apr 2017 13:21:42 +0000
Message-ID: <24676.c292172432@nixpkgs.nixlore.dev>
In-Reply-To: <24676@nixpkgs.nixlore.dev>
References: <24676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24676#issuecomment-292172432
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About testing: I've first built it as an independant package and I manually selected the PPD when installing the printer with CUPS. Then, I forked and cloned nixpkgs locally and added the package (this commit). I added the printer driver in the `printing.drivers` list in my `configuration.nix`. I reinstalled the printer, checked it was now available in the cups menu and tested printing again.
