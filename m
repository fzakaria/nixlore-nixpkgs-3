From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: Fix darwin.
Date: Sat, 19 May 2018 11:55:21 +0000
Message-ID: <40752.c390400002@nixpkgs.nixlore.dev>
In-Reply-To: <40752@nixpkgs.nixlore.dev>
References: <40752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40752#issuecomment-390400002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40752&attempt_id=a9cbfe58-6a1c-4063-937d-5f6510433e24)

Attempted: alacritty

Partial log (click to expand)
```
   |

warning: unnecessary parentheses around function argument
  --> src/index.rs:82:82
   |
82 | #[derive(Debug, Copy, Clone, Eq, PartialEq, Default, Ord, PartialOrd, Serialize, Deserialize)]
   |                                                                                  ^^^^^^^^^^^ help: remove these parentheses

building of '/nix/store/2laa7v36zs46d47w27wyfinwmbcwm7mi-alacritty-unstable-2018-04-16.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/2laa7v36zs46d47w27wyfinwmbcwm7mi-alacritty-unstable-2018-04-16.drv' failed
```
