From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ghostscript: Update URL and hash for ghostscript-9.18.tar.bz2 after upstream URL change
Date: Tue, 10 May 2016 03:46:46 +0000
Message-ID: <15342.c218052178@nixpkgs.nixlore.dev>
In-Reply-To: <15342@nixpkgs.nixlore.dev>
References: <15342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15342#issuecomment-218052178
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hashes are the same, only the format is different:

```
$ nix-hash --type sha256 --to-base32 83daf5bbbb5afbc32cab944a1afa7ceca046dbf0c3712cd5f2bd21a13e484da1
18ad90za28dxybajqwf3y3dld87cgkx1ljllmcnc7ysspfxzbnl3
```
