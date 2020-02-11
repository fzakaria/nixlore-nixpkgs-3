From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locate: don't create /var/cache
Date: Tue, 11 Feb 2020 17:19:42 +0000
Message-ID: <79022.c584748007@nixpkgs.nixlore.dev>
In-Reply-To: <79022@nixpkgs.nixlore.dev>
References: <79022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79022#issuecomment-584748007
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to ` nix-shell -p nix-info --run "nix-info -m"` you are on the 19.09 nixos channel. You are only using the `mlocate` package from unstable however the `locate` module comes from NixOS 19.09.
