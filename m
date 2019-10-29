From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xzoom: fix version
Date: Tue, 29 Oct 2019 01:20:25 +0000
Message-ID: <72178.c547214164@nixpkgs.nixlore.dev>
In-Reply-To: <72178@nixpkgs.nixlore.dev>
References: <72178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72178#issuecomment-547214164
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there's the `.24` because of the patch? I do notice exherbo has `p24` which I guess means `patch 24`. It probably should be in the version string to signify that it's in fact different than `0.34` because of the patch.
