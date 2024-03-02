From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv on non-x86
Date: Sat, 02 Mar 2024 07:18:39 +0000
Message-ID: <79926.c1974620022@nixpkgs.nixlore.dev>
In-Reply-To: <79926@nixpkgs.nixlore.dev>
References: <79926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79926#issuecomment-1974620022
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already fixed for bubblewrap and chroot

https://github.com/NixOS/nixpkgs/blob/df41961bd4b7e838cb997543ea1297f4cbd7da15/pkgs/build-support/build-fhsenv-chroot/env.nix#L30
