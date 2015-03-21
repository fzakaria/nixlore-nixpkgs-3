From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Sat, 21 Mar 2015 16:46:00 +0000
Message-ID: <3594.c84389092@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-84389092
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric nice, so with current master i get 4.45s for `nix-env -f default.nix -qa` and the same value on origin/master, so i guess that's and i can succesfully evaluate `nix-instantiate nixos/release-combined.nix` on my laptop with 4G ram and if i compare with origin/master it is almost same memory usage. I'm reverting your reverts now. If there's something i'm missing, please let me know.
