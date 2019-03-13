From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures: 19.03 edition
Date: Wed, 13 Mar 2019 00:51:23 +0000
Message-ID: <56826.c472237049@nixpkgs.nixlore.dev>
In-Reply-To: <56826@nixpkgs.nixlore.dev>
References: <56826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56826#issuecomment-472237049
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos.tests.bcachefs.x86_64-linux` fails since it is implicitly using `pkgs.linuxPackages_testing_bcachefs` which in turn is based on 4.19+ code, see #54509
