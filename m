From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Out of memory
Date: Sat, 28 Nov 2015 20:10:25 +0000
Message-ID: <11331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11331
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I build all the packages in `tmpfs on /tmp type tmpfs (rw,nosuid,nodev,relatime,size=7800000k)` from sources, **NixOS** store all the builded packages here, in `/tmp`, so after some number of it, there no more space left on partition.
Perhaps it should cleanup folder or use some cache on hard drive before each assembly.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11331
