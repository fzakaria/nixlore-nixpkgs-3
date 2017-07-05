From: "travisbhartwell" <travisbhartwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vcsh: test suite failure
Date: Wed, 05 Jul 2017 02:50:16 +0000
Message-ID: <27134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27134
X-GitHub-Login: travisbhartwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

With the latest NixOS unstable update, vcsh fails to build. I'm guessing this is related to commit f59104bc736cd47d98814da073db772298ae32d9.

This is the build output log:

https://gist.github.com/anonymous/fc7676adf4768cde590737048310016b

### Steps to reproduce

The above log is the relevant portion of the output from:

```
sudo nixos-rebuild switch --upgrade 2>&1 | tee ~/rebuild.out
```

## Technical details

* System: 17.09pre109180.0d4431cfe9 (Hummingbird)                                                                                                                                                                            
* Nix version: nix-env (Nix) 1.11.10                                                                                                                                                                                              
* Nixpkgs version: 17.09pre110094.1add3519df
* Sandboxing enabled: Yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27134
