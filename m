From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] add nginxModules.brotli
Date: Thu, 21 Jan 2016 16:31:36 +0000
Message-ID: <12525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12525
X-GitHub-Login: knupfer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds the nginx module for static and on the fly brotli compression. It needs libbrotli which needs a newer version of brotli. Because of that, brotliUnstable is included.
On my side of the internet, all packages (including nginx with the module) compile fine.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12525
base-commit: 48ea0c5e452822b05c71b3af8158e46cb4612ce8
