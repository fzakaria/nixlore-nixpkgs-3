From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.asyncssh: 1.15.1 -> 1.16.1, fixing build with some caveats around ec25519 support
Date: Wed, 01 May 2019 01:32:16 +0000
Message-ID: <60553.c488171243@nixpkgs.nixlore.dev>
In-Reply-To: <60553@nixpkgs.nixlore.dev>
References: <60553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60553#issuecomment-488171243
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... https://github.com/ronf/asyncssh/commit/1dee113bb3e4a6888de562b0413e9abd6a0f0f04

I also have https://github.com/NixOS/nixpkgs/commit/a39bb0fd995382f5fbd7547820af939bd4905759 in staging since we needed the `cryptography` update that happened there.

Though we will need https://github.com/NixOS/nixpkgs/pull/60553/commits/89e121e9c23696529713921b9d8306320351904f when update openssl and maybe we could fix the file bit permissions upstream for the `sftp` test?
