From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nginx: Don't have restart=always by default, can cause issues with letsencrypt ratelimits
Date: Tue, 10 Sep 2019 12:37:19 +0000
Message-ID: <68415.c529914663@nixpkgs.nixlore.dev>
In-Reply-To: <68415@nixpkgs.nixlore.dev>
References: <68415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68415#issuecomment-529914663
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OTOH this could also be a `nixos/acme` bug. Why are we using a fresh account per certificate creation attempt?
