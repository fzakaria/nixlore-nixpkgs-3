From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: materia-theme: check boxes broken (at least in Firefox)
Date: Wed, 14 Mar 2018 00:09:40 +0000
Message-ID: <36827.c372861495@nixpkgs.nixlore.dev>
In-Reply-To: <36827@nixpkgs.nixlore.dev>
References: <36827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36827#issuecomment-372861495
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I tried setting `XDG_DATA_DIRS=$HOME/nix-profile/share/themes`and straced firefox. It's trying to open `~/.nix-profile/share/themes/applications`. I have no idea why or what does it mean.
2. Yes, `XDG_DATA_DIRS=$HOME/nix-profile/share` should work.
