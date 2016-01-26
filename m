From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uninitialized values $priority & $oldPriority
Date: Tue, 26 Jan 2016 22:10:59 +0000
Message-ID: <12635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12635
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since round about last week I have started to see a flood of :
```
Use of uninitialized value $priority in numeric lt (<) at /nix/store/1159mlcbp9wk2r9jvkq7z7gvz10wlbig-builder.pl line 87.
Use of uninitialized value $oldPriority in numeric gt (>) at /nix/store/1159mlcbp9wk2r9jvkq7z7gvz10wlbig-builder.pl line 94.
```
when ever I do a nixos-rebuild boot.
Is this a bug or is priority depreciated?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12635
