From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?whois_doesn=E2=80=99t_work?=
Date: Thu, 31 Aug 2017 08:30:07 +0000
Message-ID: <28787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28787
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In a terminal, `whois nixos.org` returns:

```
getaddrinfo: Servname not supported for ai_socktype
```

### Steps to reproduce

1. Run `nix-shell -p inetutils --run 'whois nixos.org'`.

## Technical details

* System: 17.03.1700.51a83266d1 (Gorilla)
* Nix version: nix-env (Nix) 1.11.13
* Nixpkgs version: "17.03.1700.51a83266d1"
* Sandboxing enabled: yes

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28787
