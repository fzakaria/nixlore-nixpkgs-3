From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.1.5 -> 1.1.6
Date: Wed, 24 Jul 2019 06:54:36 +0000
Message-ID: <65315.c514505206@nixpkgs.nixlore.dev>
In-Reply-To: <65315@nixpkgs.nixlore.dev>
References: <65315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65315#issuecomment-514505206
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libsForQt5.callPackage` brings is `qt5` in scope so it would be `qt5.mkDerivation`.

so `stdenv.mkDerivation` != `mkDerivation` in this case.

Understand the confusion, it makes the expression appear rather ambiguous.
