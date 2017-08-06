From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Sun, 06 Aug 2017 20:41:56 +0000
Message-ID: <10001.c320531343@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-320531343
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wifi config seems orthogonal to using networkd for base network configuration. Any interfaces not managed by networkd will continue to work in an unmanaged mode, which other daemons like NetworkManager can happily manage for you if you need easy wifi configuration.
