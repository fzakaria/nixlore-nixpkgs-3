From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: 66.0.3 -> 66.0.4, firefox-esr: 60.6.1esr -> 60.6.2esr
Date: Mon, 06 May 2019 09:08:00 +0000
Message-ID: <61034.c489555499@nixpkgs.nixlore.dev>
In-Reply-To: <61034@nixpkgs.nixlore.dev>
References: <61034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61034#issuecomment-489555499
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also builds for me.
```
$ nix-build -j8 -A firefox-esr
/nix/store/g4m3ww4ccy8ws85x8xxm1yi1vim7shyj-firefox-60.6.2esr
$ ./result/bin/firefox --version
Mozilla Firefox 60.6.2
```
