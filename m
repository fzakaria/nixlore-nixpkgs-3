From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghcWithPackages does not properly install aeson
Date: Thu, 29 Nov 2018 13:18:51 +0000
Message-ID: <51227.c442830414@nixpkgs.nixlore.dev>
In-Reply-To: <51227@nixpkgs.nixlore.dev>
References: <51227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51227#issuecomment-442830414
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p "haskellPackages.aeson"`

or
```
nix repl
:l <nixpkgs>
:b haskellPackages.aeson
```
