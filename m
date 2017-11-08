From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [wip] meson: append new items to the original rpath
Date: Wed, 08 Nov 2017 19:41:18 +0000
Message-ID: <31228.c342935613@nixpkgs.nixlore.dev>
In-Reply-To: <31228@nixpkgs.nixlore.dev>
References: <31228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31228#issuecomment-342935613
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, sometimes it does (and it can't patch some binaries at all). Have you tried `patchelfUnstable`? Some in-tree packages use it because `patchelf` doesn't work for them.
