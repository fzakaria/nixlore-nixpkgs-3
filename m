From: "devhell" <devhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rainbowstream: 1.2.7 -> 1.3.1
Date: Sat, 07 Nov 2015 20:11:08 +0000
Message-ID: <10872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10872
X-GitHub-Login: devhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built and run locally.

This commit includes a patch which allows `rainbowstream` to use
`requests2` versions higher than `2.5.3`, since we ship a newer version.
`rainbowstream` was tested and behaved as expected.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10872
base-commit: 9a2d5cb4d52931436119ed8ddd7335e8500a2cdd
