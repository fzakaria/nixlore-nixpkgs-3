From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man path not reliable
Date: Sat, 10 Jun 2017 11:13:04 +0000
Message-ID: <22318.c307558815@nixpkgs.nixlore.dev>
In-Reply-To: <22318@nixpkgs.nixlore.dev>
References: <22318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22318#issuecomment-307558815
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really sure what helped in the end. But I couldn't view `man nix-env` and tried unsetting/setting $MANPATH, recreating the mandb cache `mandb -c`, clear bash cache `hash -r` installing/uninstalling man `nix-env -iA nixpkgs.man`. After reinstalling `nix` it suddenly worked.
