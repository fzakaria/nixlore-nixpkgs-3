From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: installer.nix test: test ZFS install use case
Date: Wed, 28 Jun 2017 21:20:31 +0000
Message-ID: <26917.c311795534@nixpkgs.nixlore.dev>
In-Reply-To: <26917@nixpkgs.nixlore.dev>
References: <26917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26917#issuecomment-311795534
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, definitely :) although I would steer clear from swap on zfs being in the tests.
