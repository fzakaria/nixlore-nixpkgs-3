From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-android
Date: Wed, 23 Sep 2015 02:56:19 +0000
Message-ID: <9973.c142476583@nixpkgs.nixlore.dev>
In-Reply-To: <9973@nixpkgs.nixlore.dev>
References: <9973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9973#issuecomment-142476583
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success in making an android app with haskell!  See [haskell-android-example](https://github.com/wavewave/haskell-android-example). I built this on `adb-fhs-shell.nix` in [nix-build-ghc-android](https://github.com/wavewave/nix-build-ghc-android) (FHS environment built by `buildFHSUserEnv`). Currently, the sample app shows number of available CPUs from haskell on GUI `TextView`.
