From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add (official?) I2P
Date: Wed, 01 Apr 2015 14:18:52 +0000
Message-ID: <7122.c88502559@nixpkgs.nixlore.dev>
In-Reply-To: <7122@nixpkgs.nixlore.dev>
References: <7122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7122#issuecomment-88502559
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just note that the official names for the respective routers for the i2p and purplei2p projects are i2p and i2pd respectively. Using i2p as attribute is better since those looking for purple will most likely understand the difference. You're missing a maintainer field and perhaps you could supplement the PR with a nixos service? Also did you test this? Perhaps add an assert for i686 Linux since the build product seems amd64 dependant.
