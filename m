From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [gitit]: Cannot override staticDir or templatesDir
Date: Sun, 20 Sep 2015 19:43:29 +0000
Message-ID: <9863.c141826643@nixpkgs.nixlore.dev>
In-Reply-To: <9863@nixpkgs.nixlore.dev>
References: <9863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9863#issuecomment-141826643
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gitit must now be manually added to the configuration.nix using for instance:
```
imports = [ <nixos/modules/services/misc/gitit.nix> ];
```
