From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix on gentoo: uim and gtk+
Date: Sun, 17 Dec 2017 16:45:33 +0000
Message-ID: <32491.c352268814@nixpkgs.nixlore.dev>
In-Reply-To: <32491@nixpkgs.nixlore.dev>
References: <32491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32491#issuecomment-352268814
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If there's some way to run a command that writes to `/nix/store/...-my-packages/etc` after the environment is more or less built, please let me know.

`buildEnv` has `postBuild` argument.
