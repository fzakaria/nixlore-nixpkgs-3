From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dde-daemon: init at 3.2.24.7
Date: Mon, 22 Oct 2018 21:31:40 +0000
Message-ID: <48839.c431995679@nixpkgs.nixlore.dev>
In-Reply-To: <48839@nixpkgs.nixlore.dev>
References: <48839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48839#issuecomment-431995679
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48839&attempt_id=ca6b953c-12ca-4416-8d3b-affd368e681b)

The following builds were skipped because they don't evaluate on aarch64-linux: dbus-factory, go-dbus-factory, go-lib, dde-daemon

Partial log (click to expand)
```

Cannot nix-instantiate `go-dbus-factory' because:
error: attribute 'go-dbus-factory' in selection path 'go-dbus-factory' not found

Cannot nix-instantiate `go-lib' because:
error: attribute 'go-lib' in selection path 'go-lib' not found

Cannot nix-instantiate `dde-daemon' because:
error: attribute 'dde-daemon' in selection path 'dde-daemon' not found

```
