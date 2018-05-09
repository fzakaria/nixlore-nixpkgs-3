From: "jD91mZM2" <jD91mZM2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pthread-w32: undefined variable 'hostPlatform'
Date: Wed, 09 May 2018 07:29:28 +0000
Message-ID: <40207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40207
X-GitHub-Login: jD91mZM2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[pthread-w32](https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/windows/pthread-w32/default.nix) complains about `hostPlatform` being undefined. Was this a typo for `stdenv.hostPlatform`? Should I send a PR?

### Steps to reproduce

Add `windows.pthreads` to `buildInputs` anywhere (you might need to cross compile to make that package exist at all, not sure)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40207
