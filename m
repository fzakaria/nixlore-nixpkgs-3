From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vs bashInteractive not discoverable
Date: Mon, 12 Jun 2023 05:12:21 +0000
Message-ID: <59209.c1586591467@nixpkgs.nixlore.dev>
In-Reply-To: <59209@nixpkgs.nixlore.dev>
References: <59209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59209#issuecomment-1586591467
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @l0b0 It's bash [with readline](https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/bash/5.1.nix#L54).

Thanks! Is this still the case though? In `nix-shell --packages bash --pure` I still seem to have readline support, being able to edit the command line as normal with arrow keys, auto-complete etc.
