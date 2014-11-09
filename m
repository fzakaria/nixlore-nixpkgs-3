From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option not recognizing local changed options
Date: Sun, 09 Nov 2014 15:42:33 +0000
Message-ID: <2877.c62307424@nixpkgs.nixlore.dev>
In-Reply-To: <2877@nixpkgs.nixlore.dev>
References: <2877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2877#issuecomment-62307424
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the `-I` option is not interpreted, I guess I can just make a patch such that it is.
This is just a matter of exporting the NIX_PATH variable within the script.
