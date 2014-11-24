From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adopt a new naming scheme to better allign with upstream:
Date: Mon, 24 Nov 2014 15:13:58 +0000
Message-ID: <5113.c64207331@nixpkgs.nixlore.dev>
In-Reply-To: <5113@nixpkgs.nixlore.dev>
References: <5113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5113#issuecomment-64207331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We avoid upper case in names (and in attribute names as well), even if used by upstream. http://nixos.org/nixpkgs/manual/#idm140737319201904 Therefore, `faust-compiler` should be better. However, both Debian and Fedora call this just `faust`...
