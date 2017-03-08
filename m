From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What's the logic for the `nixFallback` behavior in `nixos-rebuild.sh`?
Date: Wed, 08 Mar 2017 12:57:01 +0000
Message-ID: <23349.c285033572@nixpkgs.nixlore.dev>
In-Reply-To: <23349@nixpkgs.nixlore.dev>
References: <23349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23349#issuecomment-285033572
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Irrelevant as of https://github.com/NixOS/nixpkgs/commit/d72a34311a5a0034659cc0af333d2a9cc09213d6.

Just for posterity, the fallback (apparently) existed mainly to allow `nixos-rebuild` to use `nixUnstable` to use new Nix features.
