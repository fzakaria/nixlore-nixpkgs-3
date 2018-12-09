From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add LOGO to /etc/os-release
Date: Sun, 09 Dec 2018 07:00:53 +0000
Message-ID: <51774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51774
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be used by later versions of [systemd](https://github.com/systemd/systemd/commit/e7f7f19abccc25449e321b816b8f9419a5a3ec2b) and graphical applications like the [elementary desktop](https://github.com/elementary/switchboard-plug-about/commit/fe546b3ee7979a5249e6f1bcf3512e6139a6e57a).

Right now we use a patch for this: https://github.com/NixOS/nixpkgs/commit/8996825b3bc9c4b1a51da79ad01e26186d1401e5

Related to https://github.com/NixOS/nixpkgs/pull/48637#issuecomment-445500653

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51774
