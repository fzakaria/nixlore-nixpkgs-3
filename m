From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager does not set pkgconfig path
Date: Wed, 27 Nov 2019 17:53:42 +0000
Message-ID: <74349.c559191464@nixpkgs.nixlore.dev>
In-Reply-To: <74349@nixpkgs.nixlore.dev>
References: <74349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74349#issuecomment-559191464
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had to do `nix-shell -p networkmanager pkgconfig --run 'echo $PKG_CONFIG_PATH'` to make it work
