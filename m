From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initrd-network service: stop networking before stage-2
Date: Sat, 05 Oct 2019 14:52:13 +0000
Message-ID: <62297.c538656615@nixpkgs.nixlore.dev>
In-Reply-To: <62297@nixpkgs.nixlore.dev>
References: <62297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62297#issuecomment-538656615
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested this on a machine - now it uses same network interface with and without initrd networking enabled. I checked `amazon-image.nix` and it seems to me it should be fine with these changes too. Just in case, @edolstra can you have a look? I'm not sure why Amazon instances need networking in initrd so maybe I miss something here.
