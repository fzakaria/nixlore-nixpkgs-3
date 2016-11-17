From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nodejs/iojs fails to build with libreSSL
Date: Thu, 17 Nov 2016 15:30:48 +0000
Message-ID: <20499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20499
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream issue: https://github.com/nodejs/node/issues/1622

Here is how Gentoo fixed it for an old version: https://github.com/gentoo/libressl/pull/117/files

Upstream thread about migrating to libreSSL: https://github.com/nodejs/node/issues/428#issuecomment-228494226

Upstream WIP PR about migrating: https://github.com/nodejs/node/pull/9376

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20499
