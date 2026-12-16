From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 1.32.0 -> 1.33.0
Date: Wed, 16 Dec 2026 20:51:11 +0000
Message-ID: <603323.c7785389828@nixpkgs.nixlore.dev>
In-Reply-To: <603323@nixpkgs.nixlore.dev>
References: <603323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603323#issuecomment-7785389828
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@niklaskorz or @GaetanLepage I would like your opinion on the patch I did for the `gpui-apple` part becvause it was failing.

Zed 1.33.0 uses GPUI as a separate Git dependency. Its Apple build script expects `../gpui/src/scene.rs`, but Nix vendors it under `../gpui-0.2.2/src/scene.rs`.

Is what I did the best way to do this, or would you want to do something else?
