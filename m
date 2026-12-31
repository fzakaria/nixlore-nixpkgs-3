From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 1.12.1 -> 1.13.1
Date: Thu, 31 Dec 2026 18:38:54 +0000
Message-ID: <609900.c8262477470@nixpkgs.nixlore.dev>
In-Reply-To: <609900@nixpkgs.nixlore.dev>
References: <609900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609900#issuecomment-8262477470
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll run and report back on the result:

```
pr=github:NixOS/nixpkgs/5ab71a901fb07f8c53b4349b9667396074eb68f7
nix build -L --no-link "$pr"#stdenv "$pr"#hello "$pr"#meson && nix run "$pr"#hello
```
