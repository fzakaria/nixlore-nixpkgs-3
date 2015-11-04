From: "fuzzy-id" <fuzzy-id@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networking.extraHosts is overwritten by containers
Date: Wed, 04 Nov 2015 14:20:25 +0000
Message-ID: <10822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10822
X-GitHub-Login: fuzzy-id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 15.09.660.ca8f159 (Dingo) I set `networking.extraHosts` in one of my configuration files. But the value set there is not propagated to `/etc/hosts`. The only entries I have in said file are the entries needed to reach my containers. The containers themselves are configured the declarative way.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10822
