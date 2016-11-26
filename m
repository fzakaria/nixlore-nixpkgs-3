From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Sat, 26 Nov 2016 12:10:20 +0000
Message-ID: <20471.c263060057@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-263060057
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm I fail to understand why `nixos-install` takes any more time than https://github.com/NixOS/nixpkgs/commit/24f8cf08cc897f0b3c2ff4118fe30c38eed85aa6#diff-7fce4d49800213db1196b42209660eb4L94 (line 94-95) as that's essentially what nixos-install runs…

Are you sure the performance is restored when you revert that commit?
