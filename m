From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: syncthing old & insecure relases
Date: Sun, 07 Jan 2018 12:28:29 +0000
Message-ID: <33568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33568
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Currently we provide packages for the syncthing versions 0.14, 0.12 and 0.13.

The versions 0.12 and 0.13 are known to be an security issue (CVE-2017-1000420) but not marked as such. 

Is there still a need for them or can we 
a) mark them as insecure, or
b) remove them?

In any way I would at least vote for having them marked as insecure.

CC current syncthing maintainers: @pshendry @joko @peterhoeg

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33568
