From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Sat, 20 May 2017 21:40:27 +0000
Message-ID: <18315.c302900376@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-302900376
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issues I've run into with `nix-shell` are:

* You can't build and cache the environment it assembles using Hydra
* You can't install the environment on a NixOS system using `environment.systemPackages`
* It's difficult to override `nixpkgs` when using the `--packages` flag
