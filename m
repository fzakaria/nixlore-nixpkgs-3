From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 66.0.3 -> 66.0.4, firefox-esr: 60.6.1esr -> 60.6.2esr
Date: Mon, 06 May 2019 07:05:57 +0000
Message-ID: <61034.c489519408@nixpkgs.nixlore.dev>
In-Reply-To: <61034@nixpkgs.nixlore.dev>
References: <61034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61034#issuecomment-489519408
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have successfully compiled it.

```
$ nix-build -I nixpkgs=. -o firefox-esr -A pkgs.firefox-esr
/nix/store/g4m3ww4ccy8ws85x8xxm1yi1vim7shyj-firefox-60.6.2esr

$ firefox-esr/bin/firefox --version
Mozilla Firefox 60.6.2

```
