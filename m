From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtbitcointrader: 1.40.41 -> 1.40.43
Date: Fri, 04 Oct 2019 22:06:33 +0000
Message-ID: <69926.c538575289@nixpkgs.nixlore.dev>
In-Reply-To: <69926@nixpkgs.nixlore.dev>
References: <69926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69926#issuecomment-538575289
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

getting this error with nix-review when running `QtBitcoinTrader`
```
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Aborted (core dumped)
```
