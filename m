From: "wrench-exile-legacy" <wrench-exile-legacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ente-desktop: 1.7.27 -> 2.0.0
Date: Tue, 22 Dec 2026 14:48:42 +0000
Message-ID: <605720.rc5018986693@nixpkgs.nixlore.dev>
In-Reply-To: <605720.patch.eb93d2857b64@nixpkgs.nixlore.dev>
References: <605720@nixpkgs.nixlore.dev> <605720.patch.eb93d2857b64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605720#discussion_r5018986693
X-GitHub-Login: wrench-exile-legacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222144842.IXN5t8R0zIPdxg3qi1cPGv2VoQFCTSO4SOax3v00W_E@z>

> diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix

Nitpick: change `meta.changelog` to https://github.com/ente/photos-desktop/releases
```suggestion
    changelog = "https://github.com/ente/photos-desktop/releases";
```
