From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.magic-wormhole: 0.10.5 -> 0.11.2
Date: Tue, 20 Nov 2018 06:55:45 +0000
Message-ID: <50634.c440164681@nixpkgs.nixlore.dev>
In-Reply-To: <50634@nixpkgs.nixlore.dev>
References: <50634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50634#issuecomment-440164681
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I glanced at the tests and they seem to only want networking with loopback, which is the only networking allowed within a sandboxed build. (with yourself)

cc @Mic92
