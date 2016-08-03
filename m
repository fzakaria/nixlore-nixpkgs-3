From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: use --disable-setuid-sandbox by default
Date: Wed, 03 Aug 2016 19:08:12 +0000
Message-ID: <17485.c237339592@nixpkgs.nixlore.dev>
In-Reply-To: <17485@nixpkgs.nixlore.dev>
References: <17485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17485#issuecomment-237339592
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig, `nix-build --keep-going '<nixos/release.nix>' -A tests.chromium` succeeds
