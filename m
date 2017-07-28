From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pitivi can't run ("Could not import 'gi'. Make sure you have pygobject available.")
Date: Fri, 28 Jul 2017 18:48:10 +0000
Message-ID: <27724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27724
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Pitivi application won't run. it produces the following error and quits:

```
Could not import 'gi'. Make sure you have pygobject available.
```

### Steps to reproduce

Install pitivi, e.g. with `nix-env -i pitivi`, and try to run it with the `pitivi` command.

## Technical details

* System: 17.03.1504.94941cb045 (Gorilla)
* Nix version: nix-env (Nix) 1.11.11
* Nixpkgs version: 17.03.1504.94941cb045
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27724
