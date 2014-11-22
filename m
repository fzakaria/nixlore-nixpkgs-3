From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager crashes at startup with exit code 139
Date: Sat, 22 Nov 2014 02:40:44 +0000
Message-ID: <5079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5079
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetworkManager crashes at startup with exit code 139. According to `git bisect`, the offending commit is 478e4b46d1a5d42e94081532f7a9893e989a069a. This commit has nothing to do with NetworkManager, of course, so I'm completely stumped.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5079
