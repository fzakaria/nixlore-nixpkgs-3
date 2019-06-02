From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passthru.updateScript is a little hard to use
Date: Sun, 02 Jun 2019 11:54:02 +0000
Message-ID: <61935.c498024268@nixpkgs.nixlore.dev>
In-Reply-To: <61935@nixpkgs.nixlore.dev>
References: <61935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61935#issuecomment-498024268
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently they use [custom copy](https://github.com/mozilla/nixpkgs-mozilla/blob/2ff87ba7e9/update.nix) of `maintainers/scripts/update.nix` so we probably do not need to worry about overlays.
