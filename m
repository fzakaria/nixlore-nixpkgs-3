From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kde5.dolphin: QPixmap problem
Date: Mon, 07 Mar 2016 17:57:30 +0000
Message-ID: <11556.c193371324@nixpkgs.nixlore.dev>
In-Reply-To: <11556@nixpkgs.nixlore.dev>
References: <11556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11556#issuecomment-193371324
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

great, setting the environment variables in `configuration.nix` works :)
Maybe this could be done automatically at least if I do `desktopManager.kde5.enable = true;` ?

> Was the variable simply unset before, or are you using another desktop?

I'm using `awesome` without and desktop manager but at the moment that isn't working (see #13715 ).
