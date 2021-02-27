From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs: providing ImageMagick support
Date: Sat, 27 Feb 2021 11:45:15 +0000
Message-ID: <70631.c787060406@nixpkgs.nixlore.dev>
In-Reply-To: <70631@nixpkgs.nixlore.dev>
References: <70631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70631#issuecomment-787060406
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since it's disabled by default upstream and `emacs.override { withImageMagick = true; }` now works ( fixed in https://github.com/NixOS/nixpkgs/pull/114348 ) I'm going to close this.
