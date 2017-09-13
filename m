From: "georgewsinger" <georgewsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gephi: garbled text
Date: Wed, 13 Sep 2017 16:07:41 +0000
Message-ID: <25639.c329216974@nixpkgs.nixlore.dev>
In-Reply-To: <25639@nixpkgs.nixlore.dev>
References: <25639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25639#issuecomment-329216974
X-GitHub-Login: georgewsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the `libEGL warning: DRI2: failed to open swrast (search paths /run/opengl-driver/lib/dri)` on Arch Linux for a custom built package. Setting a symlink `/run/opengl-driver/lib/dri -> /usr/lib/dri` so that `swrast.so` can be found doesn't help.
