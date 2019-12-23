From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matomo: option for geolocation support
Date: Mon, 23 Dec 2019 22:43:25 +0000
Message-ID: <76200.c568598247@nixpkgs.nixlore.dev>
In-Reply-To: <76200@nixpkgs.nixlore.dev>
References: <76200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76200#issuecomment-568598247
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse The library is used to accelerate access to the GeoIP databases. Without the PHP module, pure PHP code is used which is slower.
