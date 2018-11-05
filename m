From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add a wrapper to gdb which adds gcc (or other paths) as safe path
Date: Mon, 05 Nov 2018 16:42:34 +0000
Message-ID: <11139.c435944878@nixpkgs.nixlore.dev>
In-Reply-To: <11139@nixpkgs.nixlore.dev>
References: <11139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11139#issuecomment-435944878
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick hack if you trust your nix store would be:

```
# ~/.gdbinit
set auto-load safe-path /nix
```
