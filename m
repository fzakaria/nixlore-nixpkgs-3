From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yarp (+ libace): init at 2.3.64
Date: Wed, 24 Feb 2016 20:07:26 +0000
Message-ID: <13430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13430
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds YARP, its dependency (ace), add ace licence to licences.nix (http://spdx.org/licenses/DOC.html).
Various optional dependency are not used (ie. It would be useful to add the option to enable python API but I'm not succeeding, if someone wants to help, else I'll update the request when I'll get it working
###### Things done:
- [ ] Tested via `nix.useChroot`.
- [x] Built on platform(s): linux x86-64.
- [x] Tested execution of binary products.
### Extra:

cc @therealpxc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13430
base-commit: b16dc8dcc53d1910092d8dc2f30851eef2060c16
