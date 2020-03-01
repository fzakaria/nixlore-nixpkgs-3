From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Referencing anything in `pkgs.pkgsMusl` causes hours-long build.
Date: Sun, 01 Mar 2020 12:49:44 +0000
Message-ID: <81137.c593093448@nixpkgs.nixlore.dev>
In-Reply-To: <81137@nixpkgs.nixlore.dev>
References: <81137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81137#issuecomment-593093448
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In short, you are asking why most of `pkgs.pkgsMusl` need to be build from source, contrary to main `pkgs`? That's because we do not build adaptions on Hydra because of the huge amount of resources that would take.
