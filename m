From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bundlerEnv hooks
Date: Mon, 26 Oct 2015 04:37:48 +0000
Message-ID: <10617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10617
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How can I add to `bundlerEnv`-based derivation hooks such as `shellHook` like in `mkDerivation`?
In case if I use `bundlerEnv` as a separate environment and put it into `buildInputs` in `mkDerivation`, I got error

```
installing
cp: cannot create regular file 'gems/bundler-1.7.9.gem': Permission denied
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10617
