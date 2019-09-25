From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge 1.2.2-1 doesn't start in GUI - QML not loaded properly
Date: Wed, 25 Sep 2019 07:36:15 +0000
Message-ID: <69402.c534894266@nixpkgs.nixlore.dev>
In-Reply-To: <69402@nixpkgs.nixlore.dev>
References: <69402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69402#issuecomment-534894266
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it appears to already be there.

After inspecting the binary, it wasn't wrapped with `wrapQtAppsHook`.
I believe https://github.com/NixOS/nixpkgs/commit/15e99a06a8d06f992ff4b148ee2cbeaf763a674f fixed this, and on latest master I cannot reproduce the issue.
