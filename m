From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] PythonFull improvements
Date: Sun, 12 Oct 2014 16:23:47 +0000
Message-ID: <4495.c58807767@nixpkgs.nixlore.dev>
In-Reply-To: <4495@nixpkgs.nixlore.dev>
References: <4495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4495#issuecomment-58807767
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonFullWithPkgs` could be called also something like `pythonFullBundle`, you can specify what packages environment would include and get a python interpreter with all those packages. It uses `buildEnv` internally. Previously it was called `pythonFull`, which got unfortunate results when used with `nix-shell`
