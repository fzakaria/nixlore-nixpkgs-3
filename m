From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Arduino: binaries installed through Boards Manager fail to run
Date: Mon, 01 Nov 2021 23:11:52 +0000
Message-ID: <73965.c956847153@nixpkgs.nixlore.dev>
In-Reply-To: <73965@nixpkgs.nixlore.dev>
References: <73965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73965#issuecomment-956847153
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we could use `buildFHSUserEnv` with the same packages from [`nix-env`](https://github.com/nix-community/nix-environments/blob/master/envs/arduino/shell.nix)
I expect the `buildFHSUserEnv` will be done equally to [`platformio`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/embedded/platformio/chrootenv.nix).
Maybe someone with more skill than me could help here.
