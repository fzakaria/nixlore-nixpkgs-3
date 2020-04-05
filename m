From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Sun, 05 Apr 2020 20:51:17 +0000
Message-ID: <65399.c609480612@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-609480612
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[mnemosyne](https://github.com/NixOS/nixpkgs/blob/master/pkgs/games/mnemosyne/default.nix) is also failing.
Since it's a python application that uses `pyqtwebengine` and `python.pkgs.buildPythonApplication`, what is the recommendation for a fix here?
