From: "gcerar" <gcerar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adding mount options for swap
Date: Sat, 28 Feb 2015 12:00:33 +0000
Message-ID: <6603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6603
X-GitHub-Login: gcerar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to implement mount options for swap partition? This feature could be useful for machines with SSD only drive(s). User could change to `defaults,discard` options for automatic trimming. [Man pages](http://man7.org/linux/man-pages/man8/swapon.8.html) of this feature.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6603
