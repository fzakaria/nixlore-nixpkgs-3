From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Sat, 21 Sep 2019 23:20:40 +0000
Message-ID: <68147.c533836884@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-533836884
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, I tested again on a running system and I get the assertion message. I guess you can't test this with a vm.

Also, I'm not sure if networkmanager has a concept of not using any backend. So allowing null as a value doesn't make sense. What actually matters is what's set as unmanaged.
