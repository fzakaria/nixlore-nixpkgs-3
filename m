From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Octave broken on darwin
Date: Thu, 05 Jan 2017 19:55:03 +0000
Message-ID: <21687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21687
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

https://gist.github.com/LnL7/92c752f511836744aad1b986f4284bf0
```
Terminating app due to uncaught exception 'NSRangeException', reason: '*** -[__NSArray0 objectAtIndex:]: index 0 beyond bounds for empty NSArray'
```

### Steps to reproduce

```
nix-build -A octave --argstr system x86_64-darwin
```

## Technical details

* System: (macOS 10.11.6)
* Nix version: (1.11.5)
* Nixpkgs version: (master: 1f6bb81)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21687
