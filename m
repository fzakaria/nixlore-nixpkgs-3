From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between system-essential packages
Date: Tue, 19 Feb 2019 02:14:13 +0000
Message-ID: <55886.c464951352@nixpkgs.nixlore.dev>
In-Reply-To: <55886@nixpkgs.nixlore.dev>
References: <55886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55886#issuecomment-464951352
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh it already has lowprio: https://github.com/NixOS/nixpkgs/blob/45c073e4da8ef4234f07f537238b65a31788d99b/nixos/modules/config/system-path.nix#L10

but it doesn't really work when everything has the same priority.
