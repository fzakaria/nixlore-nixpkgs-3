From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-env -i package` as root vs appending to environment.systemPackages
Date: Sun, 29 Jan 2017 09:42:48 +0000
Message-ID: <22250.c275903583@nixpkgs.nixlore.dev>
In-Reply-To: <22250@nixpkgs.nixlore.dev>
References: <22250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22250#issuecomment-275903583
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos-rebuild will update them if they are in `environment.systemPackages`

so basically `nix-env` usage is imperative and opts you out of the full system update
