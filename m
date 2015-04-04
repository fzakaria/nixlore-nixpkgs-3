From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Useless warnings like File format not recognized
Date: Sat, 04 Apr 2015 18:16:37 +0000
Message-ID: <7166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7166
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely strip should never be called in the first place. 

```
# nix-env --upgrade output
strip:/nix/store/rbrjd2yp28r7qqzpy75x88kyxwvp4z0v-calibre-2.20.0/lib/calibre/calibre/utils/ipc/worker.py: File format not recognized
```

Builds should be _quiet_ and without warnings.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7166
