From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: enableParallelBuilding should be enabled by default
Date: Sun, 28 Dec 2014 16:49:52 +0000
Message-ID: <5489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5489
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I proposed to go from whitelisting to blacklisting. Possible advantages
- Speedups for local builds (and hydra builds if we had the capacity)
- Easier to find non-parallelizable builds (i.e. seeing [enableParallelBuilding = false] -> [parallel build breaks] vs. seeing [nothing] -> [parallel builds may or may not work])

[Feedback requested]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5489
