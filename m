From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: apply wrapper to all packages in python.buildEnv extraLibs
Date: Mon, 30 Nov 2015 10:08:17 +0000
Message-ID: <11147.c160584969@nixpkgs.nixlore.dev>
In-Reply-To: <11147@nixpkgs.nixlore.dev>
References: <11147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11147#issuecomment-160584969
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, good job! I think we should also set `PYTHONHOME` for `nix-shell`, but that's out of scope here
