From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fedpkg: remove unneeded patch
Date: Thu, 29 Nov 2018 15:34:38 +0000
Message-ID: <51229.c442877261@nixpkgs.nixlore.dev>
In-Reply-To: <51229@nixpkgs.nixlore.dev>
References: <51229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51229#issuecomment-442877261
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


@marsam Can you remove `name = "${pname}-${version}";`? 
We don't need that in python packages anymore.
