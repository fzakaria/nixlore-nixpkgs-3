From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] Emacs package updates
Date: Fri, 15 Jan 2016 23:02:15 +0000
Message-ID: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides package updates, this also changes the format of the generated packages. Instead of generating JSON, the Nix expressions are generated directly. Despite this radical change, there is not a significant change in evaluation overhead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12410
base-commit: 61d7fde27c03b31abca9960fac8a2fd17cc398c3
