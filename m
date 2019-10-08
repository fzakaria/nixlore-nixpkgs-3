From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ultrastar-creator/ultrastar-manager: wrapQtAppsHook
Date: Tue, 08 Oct 2019 08:38:20 +0000
Message-ID: <70673.c539412429@nixpkgs.nixlore.dev>
In-Reply-To: <70673@nixpkgs.nixlore.dev>
References: <70673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70673#issuecomment-539412429
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A qt app should be called with `libsForQt5.callPackage` in `all-packages.nix` and use `mkDerivation` as opposed to `stdenv.mkDerivation`. And that's the qt specific deriver which automatically adds `wrapQtAppsHook` to `nativeBuildInputs`. Hence if this was packaged correctly there would be no need for such a change.

Yeah, but I don’t really care, it has been working apart from that, and I don’t have the time to rewrite this.
