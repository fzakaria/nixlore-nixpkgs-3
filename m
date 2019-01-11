From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 0.34.0.1 -> 0.34.1.1
Date: Fri, 11 Jan 2019 09:45:44 +0000
Message-ID: <53797.c453455398@nixpkgs.nixlore.dev>
In-Reply-To: <53797@nixpkgs.nixlore.dev>
References: <53797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53797#issuecomment-453455398
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change appears to break the `matrix-synapse` NixOS test (`nix-build nixos/tests/matrix-synapse.nix`): `ERROR:root:Needed pysaml2>=4.5.0 but it was not installed`
