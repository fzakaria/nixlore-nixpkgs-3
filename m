From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing-inotify is deprecated
Date: Wed, 14 Feb 2018 09:42:24 +0000
Message-ID: <34957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34957
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apparently `syncthing-intofy` is now deprecated[1] and its functionality included in the main syncthing package. I'd do a PR to "fix" this in nixpkgs myself, but I'm not sure how to deal with this kind of situation. For now `syncthing-inotify` still works, but its probably a good idea to switch to the "blessed" solution before 18.03.

@peterhoeg

[1] https://github.com/syncthing/syncthing-inotify

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34957
