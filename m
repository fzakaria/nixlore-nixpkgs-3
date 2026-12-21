From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: don't install tests
Date: Mon, 21 Dec 2026 18:00:51 +0000
Message-ID: <605629.c7921667528@nixpkgs.nixlore.dev>
In-Reply-To: <605629@nixpkgs.nixlore.dev>
References: <605629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605629#issuecomment-7921667528
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternative might be moving them to `installedTests` output, then we could run them:

https://github.com/NixOS/nixpkgs/blob/40ddc01f3dc1c4221aedbc550aaa603df4f62814/pkgs/by-name/fw/fwupd/package.nix#L136
https://github.com/NixOS/nixpkgs/blob/40ddc01f3dc1c4221aedbc550aaa603df4f62814/nixos/tests/installed-tests/fwupd.nix

But not sure how much work that would be here.
