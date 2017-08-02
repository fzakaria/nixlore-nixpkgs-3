From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Gnuradio: Enable Darwin Support
Date: Wed, 02 Aug 2017 22:29:13 +0000
Message-ID: <27344.c319816596@nixpkgs.nixlore.dev>
In-Reply-To: <27344@nixpkgs.nixlore.dev>
References: <27344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27344#issuecomment-319816596
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost! I rebased to the latest nixpkgs master and one of the inputs broke. I need to hunt it down but I'll ping you when I do.

Seems related to [gfortran failures](https://hydra.nixos.org/job/nixpkgs/trunk/gfortran5.x86_64-darwin) since this is an input for a few gr* dependencies
#27889
