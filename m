From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-info: apply SC1117 suggested fix
Date: Wed, 20 Dec 2017 00:26:31 +0000
Message-ID: <32857.c352927999@nixpkgs.nixlore.dev>
In-Reply-To: <32857@nixpkgs.nixlore.dev>
References: <32857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32857#issuecomment-352927999
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this is necessary or sufficient to unstuck the channel, but at least it fixes the test.

I thought that http://hydra.nixos.org/job/nixos/trunk-combined/tested linked from https://howoldis.herokuapp.com/ is responsible for channel updates, but it has [completed](https://hydra.nixos.org/build/66215142) 6 hours ago and the channel has not advanced.
