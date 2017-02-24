From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove myEnvFun
Date: Fri, 24 Feb 2017 15:03:18 +0000
Message-ID: <18315.c282312974@nixpkgs.nixlore.dev>
In-Reply-To: <18315@nixpkgs.nixlore.dev>
References: <18315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18315#issuecomment-282312974
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All those use cases work with `nix-shell` used together with a `default.nix`. You can specify as many dependencies as you want, fix the NIX_PATH, etc.

The only thing you'd need to do is something like a bash alias `my-project = nix-shell /path/to/my/default.nix`.

Am I missing something here?
