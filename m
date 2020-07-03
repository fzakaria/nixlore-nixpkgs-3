From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmlsec: add library path to lt_dladdsearchdir
Date: Fri, 03 Jul 2020 22:13:36 +0000
Message-ID: <68488.c653687146@nixpkgs.nixlore.dev>
In-Reply-To: <68488@nixpkgs.nixlore.dev>
References: <68488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68488#issuecomment-653687146
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `pysaml2` also has trouble with `xmlsec` and does patching: https://github.com/NixOS/nixpkgs/blob/60575b2fb70b8220b295b3dabacd8732e4a42084/pkgs/development/python-modules/pysaml2/default.nix#L28
