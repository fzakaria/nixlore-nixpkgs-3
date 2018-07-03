From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_52: 52.8.1 -> 52.9.0
Date: Tue, 03 Jul 2018 23:51:00 +0000
Message-ID: <42957.c402323076@nixpkgs.nixlore.dev>
In-Reply-To: <42957@nixpkgs.nixlore.dev>
References: <42957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42957#issuecomment-402323076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42957&attempt_id=992ae755-3a97-44e2-b5cb-f3e7318b0a71)

Attempted: spidermonkey_52

Partial log (click to expand)
```
copying path '/nix/store/sygypj8py0wmg6rpjj0689fjcgbjflpr-mozjs52-disable-mozglue.patch' from 'https://cache.nixos.org'...
copying path '/nix/store/46nc6j646ig96kcgvr951rb6bnzhqfj5-autoconf-2.13' from 'https://cache.nixos.org'...
building '/nix/store/9sgj5g8jdhc7fbf6cmsqg7mlprl9jznq-firefox-52.9.0esr.source.tar.xz.drv'...

trying http://download.cdn.mozilla.net/pub/mozilla.org/firefox/releases/52.9.0esr/source/firefox-52.9.0esr.source.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building of '/nix/store/9sgj5g8jdhc7fbf6cmsqg7mlprl9jznq-firefox-52.9.0esr.source.tar.xz.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/c7gzdfnwfxbaa133942kckbxvpg1f0cv-spidermonkey-52.9.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/c7gzdfnwfxbaa133942kckbxvpg1f0cv-spidermonkey-52.9.0.drv' failed
```
