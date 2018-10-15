From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Mon, 15 Oct 2018 15:40:28 +0000
Message-ID: <48462.c429905567@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-429905567
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if I am pushing it if I also ask this question here: 

When trying to build nixops inside a docker container (`nix build -f release.nix build.x86_64-linux`): 

```
warning: the group 'nixbld' specified in 'build-users-group' does not exist
```
