From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maestral: init at 0.2.6
Date: Tue, 13 Aug 2019 08:38:20 +0000
Message-ID: <66420.c520743888@nixpkgs.nixlore.dev>
In-Reply-To: <66420@nixpkgs.nixlore.dev>
References: <66420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66420#issuecomment-520743888
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/nixpkgs-review   maestral  nix-env -i ./result-2                                                                                                                            ~/nixpkgs-review
installing 'maestral-gui-0.2.6'
building '/nix/store/1q89y90wyvvgk1w9wb4z27warfd0n3d1-user-environment.drv'...
created 1524 symlinks in user environment
 ~/nixpkgs-review   maestral  maestral-gui                                                                                                                                         ~/nixpkgs-review
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    22213 abort      maestral-gui
```
same error
