From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulnix 1.7: build broken on master due to pyyaml bump
Date: Mon, 23 Jul 2018 10:23:09 +0000
Message-ID: <43999.c407011207@nixpkgs.nixlore.dev>
In-Reply-To: <43999@nixpkgs.nixlore.dev>
References: <43999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43999#issuecomment-407011207
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus:
```
--- ~ » nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.6.0, macOS 10.13.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs-18.03pre116939.d7d774deea"`
 - channels(ptsirakidis): `""`
 - nixpkgs: `/Users/ptsirakidis/projects/ptsirakidis/nix-config/nixpkgs`
````
