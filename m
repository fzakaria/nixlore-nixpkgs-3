From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on i3 config on nixos-unstable channel
Date: Tue, 15 Oct 2019 16:56:43 +0000
Message-ID: <70436.c542308598@nixpkgs.nixlore.dev>
In-Reply-To: <70436@nixpkgs.nixlore.dev>
References: <70436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70436#issuecomment-542308598
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philroberts: Also, a tip: try to avoid putting absolute paths in the configuration. You won't be able to install nixos (or just rebuild the system) if you don't have your home directory mounted.
