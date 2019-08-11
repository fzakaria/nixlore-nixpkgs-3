From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unison-ucm: init at 1.0.M1c alpha
Date: Sun, 11 Aug 2019 14:18:33 +0000
Message-ID: <66249.c520232048@nixpkgs.nixlore.dev>
In-Reply-To: <66249@nixpkgs.nixlore.dev>
References: <66249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66249#issuecomment-520232048
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, i guess this makes sense for nixos. Shared libraries need to be declared, right?
I've added the runtime dependencies.

That output is from `autoPatchelfHook` and since you've built it on MacOS without sandboxing ~it probably found those shared libraries from the system.~
