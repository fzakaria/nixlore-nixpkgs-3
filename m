From: "PierreR" <PierreR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: asciidoctor-pdf not accessible
Date: Fri, 24 Mar 2017 15:26:05 +0000
Message-ID: <24293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24293
X-GitHub-Login: PierreR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After installing `asciidoctor` in `17.03`, the executable `asciidoctor-pdf` is not accessible anymore. Trying to use `asciidoctor -b pdf won't work either


### Steps to reproduce
`nix-env -i asciidoctor` 
-> asciidoctor-pdf -> not available

```
→ asciidoctor -b pdf README.adoc 
asciidoctor: FAILED: missing converter for backend 'pdf'. Processing aborted. (RuntimeError)
```

## Technical details

* System: 17.03beta582.1e8c017 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: 17.03beta675.3a368d7

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24293
