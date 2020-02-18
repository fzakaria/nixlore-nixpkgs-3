From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build on master (due to lua / luarocks)
Date: Tue, 18 Feb 2020 11:15:52 +0000
Message-ID: <79870.c587411398@nixpkgs.nixlore.dev>
In-Reply-To: <79870@nixpkgs.nixlore.dev>
References: <79870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79870#issuecomment-587411398
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What _I_ don't get is what's the difference between `libluv` and `luv` - both packages seem to come from the same rockspec but it's unclear what's the difference between the two and why does `nix-build -A luajit.pkgs.luv` doesn't fail while `nix-build -A luajit.pkgs.luv.libluv` does.
