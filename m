From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc5 -> release
Date: Fri, 08 May 2020 07:41:10 +0000
Message-ID: <83350.c625685254@nixpkgs.nixlore.dev>
In-Reply-To: <83350@nixpkgs.nixlore.dev>
References: <83350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83350#issuecomment-625685254
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ggreif It works for me
```
[nix-shell:~]$ lldb
(lldb) script
Python Interactive Interpreter. To exit, type 'quit()', 'exit()' or Ctrl-D.
>>> ^D
now exiting InteractiveConsole...
(lldb) version
lldb version 10.0.0
(lldb) ^D
```

My output for `nix-shell -p nix-info --run "nix-info -m"`:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.9, NixOS, 20.09pre217537.d96bd3394b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(holger): `""`
 - channels(root): `"nixos-20.09pre223023.fce7562cf46, old-18.09.2574.a7e559a5504, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
