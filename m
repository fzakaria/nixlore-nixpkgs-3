From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastapi-sso: 0.23.0 -> 0.26.0
Date: Sat, 02 Jan 2027 16:15:54 +0000
Message-ID: <609857.rc5123227243@nixpkgs.nixlore.dev>
In-Reply-To: <609857.patch.3b4a3b56ebea@nixpkgs.nixlore.dev>
References: <609857@nixpkgs.nixlore.dev> <609857.patch.3b4a3b56ebea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609857#discussion_r5123227243
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastapi-sso/default.nix b/pkgs/development/python-modules/fastapi-sso/default.nix

As this PR switches to uv as the build system we can probably also drop this line.
