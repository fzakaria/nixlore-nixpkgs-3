From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osrm-backend: 5.18.0 -> 5.19.0
Date: Thu, 25 Oct 2018 15:54:30 +0000
Message-ID: <49108.c433106552@nixpkgs.nixlore.dev>
In-Reply-To: <49108@nixpkgs.nixlore.dev>
References: <49108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49108#issuecomment-433106552
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49108&attempt_id=8386c7e8-aba4-48d7-8839-da721264dcd8)

Attempted: osrm-backend

Partial log (click to expand)
```
shrinking /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0/bin/osrm-partition
shrinking /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0/bin/osrm-routed
shrinking /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0/bin/osrm-components
shrinking /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0/bin/osrm-datastore
shrinking /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0/bin/osrm-extract
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0/lib  /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0/bin
patching script interpreter paths in /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0
checking for references to /build in /nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0...
/nix/store/adjhfyil5dfayvl40y0vrc4xzfs6mc36-osrm-backend-5.19.0
```
