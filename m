From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] letsencrypt: 0.1.0 -> 0.4.0
Date: Thu, 25 Feb 2016 23:48:09 +0000
Message-ID: <13467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13467
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Things done:
- [x] Tested via `nix.useChroot`.
- [x] Built on platform(s): NixOS amd64
- [x] Tested compilation of all pkgs that depend on this change.
- [ ] Tested execution of binary products.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

An updated version of #12123.

When running it tries to access /etc/letsencrypt. Any ideas @benley ?

```
$ letsencrypt 
An unexpected error occurred:
OSError: [Errno 13] Permission denied: '/etc/letsencrypt'
Please see the logfile 'letsencrypt.log' for more details.
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13467
base-commit: 8b4edf10cf81e47b8ce43b42ad7e24bf00b0b697
