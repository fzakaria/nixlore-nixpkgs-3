From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mpd service: Create playlist directory
Date: Fri, 30 Jun 2017 15:35:23 +0000
Message-ID: <26990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26990
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently the playlist directory is hard coded in the configuration but not automatically created. Thus MPD will emit error messages and it is not possible to create playlists.

Alternatively, we could make the playlist directory an configurable option. However, then it is up to the user to make this directory read and writeable by MPD.

###### Things done

- [x] Tested using sandboxing
- [x]  Built on NixOS
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26990
base-commit: 20d31d7f49513121dfb2484cccb4b246f050e682
