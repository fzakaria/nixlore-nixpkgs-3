From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash: cannot create directory '/nix/store/...-bash-4.3-p42': File exist
Date: Mon, 28 Sep 2015 17:43:28 +0000
Message-ID: <10098.c143817113@nixpkgs.nixlore.dev>
In-Reply-To: <10098@nixpkgs.nixlore.dev>
References: <10098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10098#issuecomment-143817113
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pikajude said
```
<pikajude> datakurre: it's a nix bug that's exposed by darwin
<pikajude> you have to nix-store --realise /path/to/derivation.drv --option build-use-chroot false
```
Maybe I close that again now that I can get forward.
