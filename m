From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Uptimed cannot write its database
Date: Tue, 06 Jun 2017 11:12:38 +0000
Message-ID: <26421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26421
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

From the log

```
Jun 06 12:10:28 terry uptimed[15862]: uptimed: cannot write to /var/spool/uptimed/records
```

### Steps to reproduce

Try to use the `uptimed` service.

## Technical details

* System: 17.09pre108553.0011f9065a (Hummingbird)
* Nix version: nix-env (Nix) 1.11.9
* Nixpkgs version: "17.09pre108553.0011f9065a"
* Sandboxing enabled: build-use-sandbox = true

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26421
