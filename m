From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Music cannot find any album artwork
Date: Fri, 15 Apr 2016 09:46:33 +0000
Message-ID: <14717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14717
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps to reproduce
- Launch GNOME Music 3.18
- There's no artwork at all

Log:

```
(gnome-music:10404): Grilo-WARNING **: [dleyna] grl-dleyna-servers-manager.c:138: Unable to fetch the list of available servers: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name com.intel.dleyna-server was not provided by any .service files
11:43:21 WARNING    can't find artwork for album [...]
11:43:21 WARNING    can't find artwork for album [...]
11:43:21 WARNING    can't find artwork for album [...]
11:43:21 WARNING    can't find artwork for album [...]
11:43:21 WARNING    can't find artwork for album [...]
11:43:21 WARNING    can't find artwork for album [...]
11:43:21 WARNING    can't find artwork for album [...]
[...]
```
## Technical details
- System: 16.09.git.357ca80 (Flounder)
- Nix version: nix-env (Nix) 1.11.2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14717
