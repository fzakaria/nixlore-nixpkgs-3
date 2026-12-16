From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beadwork: fix tests on aarch64-linux
Date: Wed, 16 Dec 2026 10:43:13 +0000
Message-ID: <602925.rc4944509526@nixpkgs.nixlore.dev>
In-Reply-To: <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
References: <602925@nixpkgs.nixlore.dev> <602925.patch.c4401c7575e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602925#discussion_r4944509526
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216104313.5rynRu78Qdq0Ldi9K_tWIdQxtYXuS0NkF4RLzK-ZNCs@z>

> diff --git a/pkgs/by-name/be/beadwork/package.nix b/pkgs/by-name/be/beadwork/package.nix

`versionCheckHook` should be under `nativeInstallCheckInputs`
