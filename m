From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] polychromatic: init at 0.7.3
Date: Sat, 14 Aug 2021 19:42:27 +0000
Message-ID: <82609.c898950956@nixpkgs.nixlore.dev>
In-Reply-To: <82609@nixpkgs.nixlore.dev>
References: <82609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82609#issuecomment-898950956
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR now targets v0.7.0, and builds without errors, but e.g. the controller fails to run.

I am not sure which `callPackage` variant I should be using/package set I should be importing (qt5, pythonPackages, etc.).

I am also unsure how the application should be wrapped, as the controller depends on QT5, while the tray applet requires `libappindicator-gtk3`, and so on.
