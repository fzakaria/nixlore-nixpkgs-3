From: "yochai" <yochai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mfcj470dw: fix missing file error
Date: Fri, 18 Mar 2016 09:39:01 +0000
Message-ID: <14010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14010
X-GitHub-Login: yochai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The driver stopped working at some point after the 13th of Feb and the 9th of Mar with one of the unstable channel updates.
Trying to print, the filter was complaining about missing binaries, the following changes fixes it. I don't think it's the best solution, giving full paths, but I'm not sure how to compose a better one.

Tested on NixOS 3844c7fM.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14010
base-commit: 5bb0aa3bacb39ed910d6b8c7b86672d851662361
