From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-wm: fix paths related to plugins and desktop files
Date: Fri, 10 May 2019 19:27:11 +0000
Message-ID: <59940.c491404055@nixpkgs.nixlore.dev>
In-Reply-To: <59940@nixpkgs.nixlore.dev>
References: <59940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59940#issuecomment-491404055
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I think there's a comment somewhere from me about patching only when there's a plugin ecosystem that's useful. For example in pantheon `gala` isn't patched because almost all development work for plugins eventually get upstreamed. And from the looks of it this is a fork of `gala`.
