From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luaposix: init at 33.4.0
Date: Sun, 19 Feb 2017 16:34:05 +0000
Message-ID: <22974.c280930276@nixpkgs.nixlore.dev>
In-Reply-To: <22974@nixpkgs.nixlore.dev>
References: <22974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22974#issuecomment-280930276
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK.  I'm afraid nixpkgs has noone that would be more actively maintaining lua stuff.  I just started using it a few months ago.

`meta.hydraPlaforms` is meant just for cases where we want Hydra only build a subset of `platforms`, typically due to taking too much time or space.
