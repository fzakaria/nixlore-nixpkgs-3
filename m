From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mingw fixes
Date: Sat, 21 Jul 2018 14:07:37 +0000
Message-ID: <43890.c406798978@nixpkgs.nixlore.dev>
In-Reply-To: <43890@nixpkgs.nixlore.dev>
References: <43890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43890#issuecomment-406798978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43890&attempt_id=4d8658fe-07fa-4cd4-9533-e9e9bf10a62b)

Attempted: file, gettext, libxml2, libxslt, ncurses, openssl

Partial log (click to expand)
```
  /nix/store/2wxf06pcnlzj3xp2nfkakbnkbnmc1ap6-libxslt-1.1.32-bin
  /nix/store/ykj83f0k4qv7j92siv3fg58lmxlj34yn-file-5.33
copying path '/nix/store/ykj83f0k4qv7j92siv3fg58lmxlj34yn-file-5.33' from 'https://cache.nixos.org'...
copying path '/nix/store/2wxf06pcnlzj3xp2nfkakbnkbnmc1ap6-libxslt-1.1.32-bin' from 'https://cache.nixos.org'...
/nix/store/ykj83f0k4qv7j92siv3fg58lmxlj34yn-file-5.33
/nix/store/j8811bfarsmi4vg4p8l53ggcfpbb1jim-gettext-0.19.8.1
/nix/store/9pvxq544f5jsg720gawbr4amlls4q04p-libxml2-2.9.8-bin
/nix/store/2wxf06pcnlzj3xp2nfkakbnkbnmc1ap6-libxslt-1.1.32-bin
/nix/store/f112h1icg77r31zn0ym2fmswsbdklb93-ncurses-6.1
/nix/store/a0w685vyychvsi91x4mh4f592hyazfyg-openssl-1.0.2o-bin
```
