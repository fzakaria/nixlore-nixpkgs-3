From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installer: Don't run as root
Date: Thu, 08 Aug 2019 22:51:13 +0000
Message-ID: <66338.c519715373@nixpkgs.nixlore.dev>
In-Reply-To: <66338@nixpkgs.nixlore.dev>
References: <66338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66338#issuecomment-519715373
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/66338/commits/bd59a8b787e2e7cc78db36d082df4d5817d909be was needed so users can use gparted and it will call into `pkexec` so we don't have to use a custom `sudo` desktop item.

They'll need no kind of authentication because of the polkit rule we added.
