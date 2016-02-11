From: "benwbooth" <benwbooth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Remove double-backslashes from grub conf file
Date: Thu, 11 Feb 2016 20:06:42 +0000
Message-ID: <12943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12943
X-GitHub-Login: benwbooth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The double-backspashes in the splashimage, kernel, and initrd sections serve no purpose and confuse pygrub

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12943
base-commit: fce433a6c04237d64037b48744e1cb6abf5cf8e7
