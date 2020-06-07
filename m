From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron_3: refactor
Date: Sun, 07 Jun 2020 17:14:17 +0000
Message-ID: <86230.c640250334@nixpkgs.nixlore.dev>
In-Reply-To: <86230@nixpkgs.nixlore.dev>
References: <86230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86230#issuecomment-640250334
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `aarch64` failure of `electron_3` is present on master too: https://hydra.nixos.org/build/120910216 so it is not a regression.

Filed a patchelf issue here: https://github.com/NixOS/patchelf/issues/208
