From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Let users install fonts to their HOME directory
Date: Mon, 28 Apr 2014 18:22:59 +0000
Message-ID: <2437.c41594416@nixpkgs.nixlore.dev>
In-Reply-To: <2437@nixpkgs.nixlore.dev>
References: <2437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2437#issuecomment-41594416
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, but we have to add that xdg stuff, as `~/.fonts` will become obsolete in the future. Right now `makeFontsConf` won't let us do `<dir prefix="xdg">…`.
