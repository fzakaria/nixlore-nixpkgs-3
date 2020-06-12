From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-screenshot: remove (has been archived upstream)
Date: Fri, 12 Jun 2020 12:35:03 +0000
Message-ID: <89040.c643247134@nixpkgs.nixlore.dev>
In-Reply-To: <89040@nixpkgs.nixlore.dev>
References: <89040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89040#issuecomment-643247134
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`deepin-screen-recorder` isn't packaged, and when removing packages we usually provide a message in `aliases.nix`, pointing users to alternatives.

Simply removing it without anyone else reviewing this PR is probably not what should happen usually. I was quite confused seeing `deepin.deepin-screenshot` just disappeared, and even more when the suggested alternative isn't in nixpkgs.

Do you plan to introduce `deepin-screen-recorder` to nixpkgs, or what's the plan forward?

Also cc @worldofpeace for the deepin ecosystem.
