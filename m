From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opera crashes when saving an image
Date: Sat, 06 Oct 2018 12:17:10 +0000
Message-ID: <47968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47968
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Go to http://www.toledorocket.com/perftest/gfx/test.jpg
Press Control-s
Instant crash

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.73, NixOS, 18.09.git.7f70ebf (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
opera --version
53.0.2907.99
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47968
