From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/duplicity: missing python-swiftclient dependancy
Date: Thu, 24 May 2018 20:30:47 +0000
Message-ID: <41052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41052
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The duplicity package is missing the python-swiftclient library necessary to connect to OpenStack Swift destinations

## Context
```
> # duplicity /source swift://destination
BackendException: Swift backend requires the python-swiftclient library.
Exception: No module named swiftclient
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41052
