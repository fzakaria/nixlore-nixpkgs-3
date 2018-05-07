From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eventstore: 4.1.0 -> 4.1.1
Date: Mon, 07 May 2018 11:51:21 +0000
Message-ID: <40112.c387040962@nixpkgs.nixlore.dev>
In-Reply-To: <40112@nixpkgs.nixlore.dev>
References: <40112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40112#issuecomment-387040962
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40112&attempt_id=c3180512-5def-4a12-aa54-9126d467a267)

Attempted: eventstore

Partial log (click to expand)
```
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
Reverted ./src/EventStore.Transport.Http/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
Reverted ./src/EventStore.Projections.Core.Tests/Properties/AssemblyInfo.cs
fatal: Not a git repository (or any parent up to mount point /)
Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
Reverted ./src/EventStore.Common/Utils/VersionInfo.cs
installing
/nix/store/4wbgv0x3xw8dycjxkffvagb49s2xkp12-EventStore-4.1.1
```
