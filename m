From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dde-daemon: init at 3.2.24.7
Date: Mon, 22 Oct 2018 21:31:42 +0000
Message-ID: <48839.c431995692@nixpkgs.nixlore.dev>
In-Reply-To: <48839@nixpkgs.nixlore.dev>
References: <48839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48839#issuecomment-431995692
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48839&attempt_id=dafea469-3a35-4976-866f-2a2188727181)

The following builds were skipped because they don't evaluate on x86_64-darwin: dbus-factory, go-dbus-factory, go-lib, dde-daemon

Partial log (click to expand)
```

Cannot nix-instantiate `go-dbus-factory' because:
error: attribute 'go-dbus-factory' in selection path 'go-dbus-factory' not found

Cannot nix-instantiate `go-lib' because:
error: attribute 'go-lib' in selection path 'go-lib' not found

Cannot nix-instantiate `dde-daemon' because:
error: attribute 'dde-daemon' in selection path 'dde-daemon' not found

```
