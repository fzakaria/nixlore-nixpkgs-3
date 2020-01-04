From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome3 and Pantheon in the same system does not build
Date: Sat, 04 Jan 2020 03:21:09 +0000
Message-ID: <64611.c570752258@nixpkgs.nixlore.dev>
In-Reply-To: <64611@nixpkgs.nixlore.dev>
References: <64611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64611#issuecomment-570752258
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues above are fixed but now the conflict occurs in `environment.variables.NIX_GSETTINGS_OVERRIDES_DIR`. Solution would be https://github.com/NixOS/nixpkgs/issues/54150
