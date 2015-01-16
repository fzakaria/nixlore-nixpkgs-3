From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vnstat wants to access files in `/var/lib`
Date: Fri, 16 Jan 2015 17:54:27 +0000
Message-ID: <5807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5807
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just played around with `vnstat`. It wants to open `/var/lib/vnstat`, which, obviousely, did not exist. It exited afterwards with an error.

Maybe this should be fixed by patching it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5807
