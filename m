From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjpeg: disable tests for aarch64 linux
Date: Thu, 08 Aug 2019 11:34:07 +0000
Message-ID: <65926.c519481221@nixpkgs.nixlore.dev>
In-Reply-To: <65926@nixpkgs.nixlore.dev>
References: <65926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65926#issuecomment-519481221
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was reasonable to disable the tests because they always failed on aarch64-linux since they were enabled.

> because the tested binaries were not created.

Care to explain what a `tested` binary is in this context?
This seems to build fine again
* https://hydra.nixos.org/build/98513719#tabs-summary
