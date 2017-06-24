From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot update, getting openldap No such file or directory
Date: Sat, 24 Jun 2017 03:00:12 +0000
Message-ID: <26806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26806
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run `nixos-rebuild switch` i'm getting the error:

```
building path(s) ‘/nix/store/wmal0dyqkrwfqh083axzgxbzinz3bd7a-system-path’
error: getting attributes of path ‘/nix/store/lq48xvds987zlvvnpjwnnaxzi4m6vdq4-openldap-2.4.44-dev’: No such file or directory
```

I'm not sure what might be causing it since I haven't changed anything. I tried running `nixos-rebuild switch --upgrade` but had the same error.

## Technical details

* System: (NixOS: 17.03.1298.5bafc71b61 (Gorilla))
* Nix version: (nix-env (Nix) 1.11.9)
* Nixpkgs version: ("17.03.1395.9b948ea439")
* Sandboxing enabled: (build-use-sandbox = true)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26806
