From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matomo: option for geolocation support
Date: Mon, 23 Dec 2019 11:56:04 +0000
Message-ID: <76200.c568455297@nixpkgs.nixlore.dev>
In-Reply-To: <76200@nixpkgs.nixlore.dev>
References: <76200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76200#issuecomment-568455297
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dasJ thanks, I had no idea that the downloaded databases are outdated. Closing this.

[For future reference: this may not even need an option, we create the symlink unconditionally (Matomo treats broken symlink as no database) and add to the manual that the geoip updater needs to be enabled for geolocation.]
