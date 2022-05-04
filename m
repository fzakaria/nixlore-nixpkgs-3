From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iOS building is broken
Date: Wed, 04 May 2022 14:26:56 +0000
Message-ID: <55917.c1117381449@nixpkgs.nixlore.dev>
In-Reply-To: <55917@nixpkgs.nixlore.dev>
References: <55917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55917#issuecomment-1117381449
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.4.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(raskolnikov): `"darwin, nixpkgs-22.05pre374749.abfd3117917"`
 - nixpkgs: `/Users/raskolnikov/.nix-defexpr/channels/nixpkgs`
```
