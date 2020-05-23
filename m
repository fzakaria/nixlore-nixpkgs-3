From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dstask: init at 0.18
Date: Sat, 23 May 2020 20:17:49 +0000
Message-ID: <87383.c633131784@nixpkgs.nixlore.dev>
In-Reply-To: <87383@nixpkgs.nixlore.dev>
References: <87383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87383#issuecomment-633131784
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [go-modules/generic/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/go-modules/generic/default.nix) I saw [this recent change](https://github.com/NixOS/nixpkgs/commit/9761128d2da7bf4d878982918242e43ae28f9b94). I've [updated the PR](https://github.com/NixOS/nixpkgs/pull/87383/commits/311de3ecdc65dec83f16299d0d93551e744b2c3e) to use `vendorSha256` instead of `modSha256`.
