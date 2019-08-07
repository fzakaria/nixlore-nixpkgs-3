From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wolfssl: 4.0.0 -> 4.1.0
Date: Wed, 07 Aug 2019 15:31:51 +0000
Message-ID: <66191.c519149589@nixpkgs.nixlore.dev>
In-Reply-To: <66191@nixpkgs.nixlore.dev>
References: <66191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66191#issuecomment-519149589
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bet the `postInstall` has something to do with it. Maybe remove the `outputs` to ensure that `make` actually installs things.
