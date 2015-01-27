From: "solatis" <solatis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: k3b misses cdrkit dependency
Date: Tue, 27 Jan 2015 07:56:32 +0000
Message-ID: <6002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6002
X-GitHub-Login: solatis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current unstable channel, k3b complains about a missing "cdrecord" executable. This executable can be found in the "cdrkit" package. After manually installing this package, k3b works fine.

This dependency should be added to the k3b package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6002
