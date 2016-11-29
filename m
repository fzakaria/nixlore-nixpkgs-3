From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fails to install nixos
Date: Tue, 29 Nov 2016 09:35:32 +0000
Message-ID: <20783.c263521330@nixpkgs.nixlore.dev>
In-Reply-To: <20783@nixpkgs.nixlore.dev>
References: <20783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20783#issuecomment-263521330
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run `nix-instantiate -E '<nixpkgs>' -A lib.nixpkgsVersion`.
