From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.9 -> 0.6.0
Date: Sat, 25 Aug 2018 07:03:35 +0000
Message-ID: <45617.c415946606@nixpkgs.nixlore.dev>
In-Reply-To: <45617@nixpkgs.nixlore.dev>
References: <45617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45617#issuecomment-415946606
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64 is probably due to that libgda haven't been successfully built since this build: https://hydra.nixos.org/build/69293962 on aarch64.
