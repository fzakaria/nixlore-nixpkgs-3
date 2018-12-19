From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: No matching distribution found for graphviz (from objgraph==3.4.0)
Date: Wed, 19 Dec 2018 08:52:51 +0000
Message-ID: <52518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52518
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Using latest git master I get this error:

```
Collecting graphviz (from objgraph==3.4.0)                                                                                                                                                                                        
  Could not find a version that satisfies the requirement graphviz (from objgraph==3.4.0) (from versions: )                                                                                                                       
No matching distribution found for graphviz (from objgraph==3.4.0)
```

I guess results from plex but not really sure.

### Steps to reproduce

1. fetch git master
2. try to rebuild and have plex installed

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-linux"`                              
 - host os: `Linux 4.14.82, NixOS, 19.03.git.e651ea5 (Koi)`
 - multi-user?: `yes`                                     
 - sandbox: `yes`                                        
 - version: `nix-env (Nix) 2.1.3`                        
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 - channels(root): `"nixos-19.03pre158278.ea0b564c948"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52518
