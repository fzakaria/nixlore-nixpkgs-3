From: "ewok-old" <ewok-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Tue, 05 Jan 2021 17:14:30 +0000
Message-ID: <83434.c754772512@nixpkgs.nixlore.dev>
In-Reply-To: <83434@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#issuecomment-754772512
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp 

> Does anybody have experience how to properly genereate the `.desktop` file to make cryptomator visible in Desktop Environments?

You can make use of `makeDesktopItem` function.
e.g. https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/protonvpn-gui/default.nix#L20-L28
