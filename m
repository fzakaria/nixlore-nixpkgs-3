From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Thu, 31 Dec 2026 02:54:11 +0000
Message-ID: <582923.rc5105508534@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc5104628779@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc5104628779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r5105508534
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hassette-wire/default.nix b/pkgs/development/python-modules/hassette-wire/default.nix

Done—hassette-wire now inherits `version` and `src` from `hassette` and keeps `pyproject = true`.
