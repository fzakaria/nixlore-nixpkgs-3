From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.3.4 -> 1.4.0
Date: Wed, 18 Mar 2020 14:41:59 +0000
Message-ID: <82822.c600662591@nixpkgs.nixlore.dev>
In-Reply-To: <82822@nixpkgs.nixlore.dev>
References: <82822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82822#issuecomment-600662591
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested syncing with the Android Syncthing client, which is currently at version 1.3.4, and it worked fine. Everything seems normal :)

The log indicates that an upgrade was detected, so it took some additional steps. I haven't noticed any changes due to the monitor process.

```
syncthing v1.4.0 "Fermium Flea" (go1.14 linux-amd64) nix@nix 1970-01-01 00:00:01 UTC
Archiving a copy of old config file format at: /var/lib/syncthing/.config/syncthing/config.xml.v29
No automatic upgrades; STNOUPGRADE environment variable defined.
My ID: ***
Single thread SHA256 performance is 270 MB/s using minio/sha256-simd (183 MB/s using crypto/sha256).
Hashing performance is 234.15 MB/s
Migrating database to schema version 9...
Compacting database after migration...
Detected upgrade from v1.3.4 to v1.4.0
Overall send rate is unlimited, receive rate is unlimited
```
