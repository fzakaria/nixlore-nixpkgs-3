From: "nimakalantar" <nimakalantar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Thu, 31 Dec 2026 02:54:17 +0000
Message-ID: <582923.rc5105509030@nixpkgs.nixlore.dev>
In-Reply-To: <582923.rc5104641610@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.rc5104641610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r5105509030
X-GitHub-Login: nimakalantar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fair-async-rlock/default.nix b/pkgs/development/python-modules/fair-async-rlock/default.nix

Done—switched to `fetchPypi` (passing the underscore PyPI name `fair_async_rlock` for the URL) and dropped `fetchFromGitHub`.
