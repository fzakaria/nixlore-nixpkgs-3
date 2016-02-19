From: "kragniz" <kragniz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] requests2: 2.8.1 -> 2.9.1
Date: Fri, 19 Feb 2016 06:43:46 +0000
Message-ID: <13116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13116
X-GitHub-Login: kragniz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested manually locally. Sanity checked with:

```
~/g/nixpkgs (requests2-2.9.1) $ nix-shell -I nixpkgs=/home/kragniz/git/nixpkgs/ -p python27Packages.requests2 --pure --run "python -c 'import requests; print requests.__version__'"
2.9.1
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13116
base-commit: 412dd80149e837ef89171f1fe0f0423e3b72aa21
