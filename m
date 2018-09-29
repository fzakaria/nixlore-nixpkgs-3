From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: bad default settings (perms 700 on home)
Date: Sat, 29 Sep 2018 13:33:29 +0000
Message-ID: <47513.c425645642@nixpkgs.nixlore.dev>
In-Reply-To: <47513@nixpkgs.nixlore.dev>
References: <47513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47513#issuecomment-425645642
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is easy but it will break all existing setups. We could add a `if versionAtLeast config.system.stateVersion "18.09"` and mention it in the release changes.
