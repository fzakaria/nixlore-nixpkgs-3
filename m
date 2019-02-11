From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Lua: moving some package to the luarocks whitelist
Date: Mon, 11 Feb 2019 17:36:52 +0000
Message-ID: <55305.c462420521@nixpkgs.nixlore.dev>
In-Reply-To: <55305@nixpkgs.nixlore.dev>
References: <55305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55305#issuecomment-462420521
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming from here:

https://github.com/NixOS/nixpkgs/blob/ae8ae1de154b433dcefa3d23aa3905579179b474/pkgs/development/tools/misc/luarocks/setup-hook.sh#L12

`${unzip}` is expanding to nothing, and so `/bin` is added to PATH.
