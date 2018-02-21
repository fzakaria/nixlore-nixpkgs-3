From: "svsdep" <svsdep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrome-gnome-shell doesn't work in 17.09
Date: Wed, 21 Feb 2018 10:01:20 +0000
Message-ID: <34184.c367273241@nixpkgs.nixlore.dev>
In-Reply-To: <34184@nixpkgs.nixlore.dev>
References: <34184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34184#issuecomment-367273241
X-GitHub-Login: svsdep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works just fine with the latest unstable and a following config:
```js
environment.systemPackages = with pkgs; [
  firefox
  chrome-gnome-shell
];

nixpkgs.config.firefox.enableGnomeExtensions = true;
```
