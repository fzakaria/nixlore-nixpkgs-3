From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 14 Apr 2015 15:40:07 +0000
Message-ID: <7272.c92916351@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-92916351
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman: It doesn't need to be from GitHub, it can be fetched from a local path as well (just replace `fetchgit` with a path).

So for example:

``` nix
import "${/path/to/your/hydra/source}/hydra-module.nix"
```
