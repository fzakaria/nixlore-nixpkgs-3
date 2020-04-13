From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Mon, 13 Apr 2020 17:49:15 +0000
Message-ID: <83597.r392311700@nixpkgs.nixlore.dev>
In-Reply-To: <83597@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#pullrequestreview-392311700
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

please fix:
```
$ ./results/dgedit/bin/dgedit
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
https://nixos.org/nixpkgs/manual/#sec-language-qt
