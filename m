From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Error message with root installation
Date: Thu, 17 Dec 2015 17:00:43 +0000
Message-ID: <11792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11792
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-env -i irssi --show-trace
installing ‘irssi-0.8.17’
error: opening lock file ‘/nix/store/amgxsp45kk5gp6flz43frgybs9idic73-env-manifest.nix.lock’: Permission denied
```

Just print out the required root command for a multi-user setup with a link to the documentation or something similar to fix this situation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11792
