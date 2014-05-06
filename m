From: "proger" <proger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: default.upstream ?
Date: Tue, 06 May 2014 19:31:30 +0000
Message-ID: <2545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2545
X-GitHub-Login: proger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are lots (38) of files named `default.upstream` like [this](/NixOS/nixpkgs/tree/master/pkgs/development/tools/slimerjs/default.upstream.git) or [that](/NixOS/nixpkgs/tree/master/pkgs/os-specific/linux/sysdig/default.upstream) that seem to be a nice attempt to automatically generate attributes, but there's no way to evaluate these files within nixpkgs.

I guess this is the work of solely @7c6f434c. Could you share the hacks?
Perhaps these can be rewritten to use purely nix solutions like using `--read-write-mode` or recursive nix.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2545
