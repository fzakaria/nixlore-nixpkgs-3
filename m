From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caps lock indicator light does not work during stage 1 boot
Date: Mon, 18 Jan 2016 20:57:37 +0000
Message-ID: <12456.c172652016@nixpkgs.nixlore.dev>
In-Reply-To: <12456@nixpkgs.nixlore.dev>
References: <12456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12456#issuecomment-172652016
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs/tools/X11/ckbcomp/default.nix` isn't used in stage-1 in any way - this is probably either kernel or udev regression.
