From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] strawberry: init at 0.6.3
Date: Wed, 28 Aug 2019 13:40:13 +0000
Message-ID: <67605.c525749930@nixpkgs.nixlore.dev>
In-Reply-To: <67605@nixpkgs.nixlore.dev>
References: <67605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67605#issuecomment-525749930
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would run nix-review but it's trying to run a mass rebuild so I might try again when nixpkgs moves forwards

This touches  `taglib` so it's likely you have to rebuild gstreamer.
