From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qgis: fix python console and processing plugin
Date: Wed, 05 Aug 2015 22:59:37 +0000
Message-ID: <9138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9138
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR addresses #9121.

It seems that python module `PyQt4.Qsci` has to be put in the same directory as `PyQt4` itself. Hence the symlinks. Suggestions are welcome.

I haven’t tested the processing plugin, just checked that the error messages have disappeared. @mucaho: would you like to test it?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9138
base-commit: 37ff33196fe245d0c12cb1b84389e88d40bbb717
