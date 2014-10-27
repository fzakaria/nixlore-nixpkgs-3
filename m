From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wrong pulseaudio started by KDE
Date: Mon, 27 Oct 2014 12:41:33 +0000
Message-ID: <4663.c60586425@nixpkgs.nixlore.dev>
In-Reply-To: <4663@nixpkgs.nixlore.dev>
References: <4663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4663#issuecomment-60586425
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, wait, [there it is](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/display-managers/default.nix#L68). It should be `config.hardware.pulseaudio.package` instead of `pkgs.pulseaudio`.
