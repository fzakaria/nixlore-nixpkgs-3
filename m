From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qjoypad: 4.1.0 -> 4.3.0
Date: Thu, 28 Nov 2019 04:18:13 +0000
Message-ID: <74330.r324047414@nixpkgs.nixlore.dev>
In-Reply-To: <74330@nixpkgs.nixlore.dev>
References: <74330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74330#pullrequestreview-324047414
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running it as is creates:
```
[nix-shell:/home/jon/.cache/nix-review/pr-74330-1]$ ./results/qjoypad/bin/qjoypad
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```

please read: https://nixos.org/nixpkgs/manual/#sec-language-qt
