From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: builder for '/nix/store/dhgw6r3yyglkirlf2blq35bdphfvczz1-rofi-unwrapped-1.5.4.drv' failed with exit code 1
Date: Sat, 24 Apr 2021 05:47:52 +0000
Message-ID: <87741.c826039695@nixpkgs.nixlore.dev>
In-Reply-To: <87741@nixpkgs.nixlore.dev>
References: <87741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87741#issuecomment-826039695
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT `rofi` does not support macOS: https://github.com/davatorium/rofi/issues/229.

The package in nixpkgs is now marked as Linux-only.
