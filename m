From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Add a better description to enable options.
Date: Mon, 17 Aug 2015 20:08:31 +0000
Message-ID: <9306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9306
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many of the `enable` option are a variation of the following statement `Whether to enable /x/ (daemon|* service).`  These messages do not help to discover services which might be interesting to enable.

The description of the `enable` option should contain a long description of what the program which is enabled is doing.  More likely, these information are likely provided as part of the long description of the packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9306
