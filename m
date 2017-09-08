From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quasselcore doesn't work because qt5 libs don't have sqlite plugin enabled
Date: Fri, 08 Sep 2017 14:37:48 +0000
Message-ID: <28911.c328120680@nixpkgs.nixlore.dev>
In-Reply-To: <28911@nixpkgs.nixlore.dev>
References: <28911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28911#issuecomment-328120680
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quassel puts its store path in `ExecPath=`. I guess that https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/sddm.nix is a good example of a Qt service.
