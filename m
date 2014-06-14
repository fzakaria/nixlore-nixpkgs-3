From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-option not recognizing local changed options
Date: Sat, 14 Jun 2014 13:39:38 +0000
Message-ID: <2877.c46088187@nixpkgs.nixlore.dev>
In-Reply-To: <2877@nixpkgs.nixlore.dev>
References: <2877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2877#issuecomment-46088187
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, I understand what you mean, in the mean time there is a work around where you can change the NIX_PATH env-variable to list nixpkgs=... before using nixos-option.
