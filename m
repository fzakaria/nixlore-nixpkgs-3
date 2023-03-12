From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radare2 with Ghidra
Date: Sun, 12 Mar 2023 19:54:52 +0000
Message-ID: <86448.c1465285150@nixpkgs.nixlore.dev>
In-Reply-To: <86448@nixpkgs.nixlore.dev>
References: <86448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86448#issuecomment-1465285150
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my attempt at packaging rz-ghidra https://github.com/NixOS/nixpkgs/pull/220885

With this, you can do

```nix
cutter.withPlugins (ps: with ps; [ rz-ghidra ])
```

```nix
rizin.withPlugins (ps: with ps; [ rz-ghidra ])
```
