From: "jul1u5" <jul1u5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl in current-system by default
Date: Tue, 13 Oct 2020 17:06:44 +0000
Message-ID: <57804.c707883761@nixpkgs.nixlore.dev>
In-Reply-To: <57804@nixpkgs.nixlore.dev>
References: <57804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57804#issuecomment-707883761
X-GitHub-Login: jul1u5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see `perl` is now in [`defaultPackages`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/system-path.nix#L45). I've set `environment.defaultPackages` to `[]` and I no longer have `perl` :+1:
