From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 15:20:43 +0000
Message-ID: <60423.c492700531@nixpkgs.nixlore.dev>
In-Reply-To: <60423@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#issuecomment-492700531
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my latest commit:

```nix
error: anonymous function at /home/stanislas/nixpkgs/pkgs/applications/editors/vscode/generic.nix:1:1 called without required argument 'sha256', at /home/stanislas/nixpkgs/lib/customisation.nix:69:12
```

If I drop rec as you suggested above:

```
error: undefined variable 'version' at /home/stanislas/nixpkgs/pkgs/applications/editors/vscode/vscode.nix:32:22
```
