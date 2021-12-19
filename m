From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unwrapped GCC is propagated to user environments
Date: Sun, 19 Dec 2021 23:15:07 +0000
Message-ID: <21751.c997479977@nixpkgs.nixlore.dev>
In-Reply-To: <21751@nixpkgs.nixlore.dev>
References: <21751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997479977
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After reading https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/default.nix#L36, I think I see a possible source of confusion. To clarify, my comment above (https://github.com/NixOS/nixpkgs/issues/21751#issuecomment-997471353) does not refer to a cross build: The build that failed on aarch64 was supposed to generate aarch64 binaries. The `x86_64` examples are on my own laptop, and the `aarch64` examples are being run on Oracle Cloud.
