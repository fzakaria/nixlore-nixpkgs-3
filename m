From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: make sip-module name overridable
Date: Thu, 27 Dec 2018 20:15:34 +0000
Message-ID: <52956.c450223220@nixpkgs.nixlore.dev>
In-Reply-To: <52956@nixpkgs.nixlore.dev>
References: <52956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52956#issuecomment-450223220
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, one is `sip-4.19.13.dist-info`, another is `PyQt5_sip-4.19.13.dist-info`.
The files in common are `sipconfig.py`, `sipdistutils.py`, `bin/sip` and `include/sip.h`. (They are gone with `--no-tools` option proposed in #52968.)
