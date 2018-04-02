From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (create-cycle-app): init at 4.0.0
Date: Mon, 02 Apr 2018 23:59:22 +0000
Message-ID: <38077.c378085090@nixpkgs.nixlore.dev>
In-Reply-To: <38077@nixpkgs.nixlore.dev>
References: <38077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38077#issuecomment-378085090
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38077&attempt_id=51af67d7-061c-4a21-9a47-ac54bd8b738e)

The following builds were skipped because they don't evaluate on aarch64-linux: nodePackages.create-cycle-app

Partial log (click to expand)
```
Cannot nix-instantiate `nodePackages.create-cycle-app' because:
[31;1merror:[0m attribute 'create-cycle-app' in selection path 'nodePackages.create-cycle-app' not found

```
