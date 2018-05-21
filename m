From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -qaP lists package that doesn't appear in <nixpkgs>
Date: Mon, 21 May 2018 08:57:39 +0000
Message-ID: <40865.c390595239@nixpkgs.nixlore.dev>
In-Reply-To: <40865@nixpkgs.nixlore.dev>
References: <40865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40865#issuecomment-390595239
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`<nixpkgs>` points to `nixos-18.03.132405.ee80654b526`, which dos not have `openzwave`; you can use `<nixpkgs-unstable>` for the channel from `nix-channel --list`. Invoke the command with `sudo` to see the root channels name.
