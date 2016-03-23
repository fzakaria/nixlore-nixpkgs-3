From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i3-gaps as a package/package option?
Date: Wed, 23 Mar 2016 05:13:04 +0000
Message-ID: <14142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14142
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

Does it make sense to have i3-gaps as a package and/or windowManager option? If I understand the releases seem to match up (i3-4.11 and i3-gaps-4.11 are the same aside from the gaps additions).
ide from the gaps additions).

Maybe:

```
services.xserver = {
  windowManager = {
    i3 {
       enable = true;
       gaps = true;
    }
  }
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14142
