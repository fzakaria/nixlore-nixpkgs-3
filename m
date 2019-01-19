From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xdg-desktop-portal{,-gtk}: 1.1.0 -> 1.2.0
Date: Sat, 19 Jan 2019 05:35:43 +0000
Message-ID: <54299.c455751720@nixpkgs.nixlore.dev>
In-Reply-To: <54299@nixpkgs.nixlore.dev>
References: <54299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54299#issuecomment-455751720
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `librsvg` is added by `wrapGAppsHook` but it will probably be better to list it explicitly with a comment that it is needed for icon validator to support SVG.

Though it looks like they [switched to validator from flatpak](https://github.com/SSilence/selfoss/blob/c83fbdfd6c5a3fe1e6a8c61f13aa16805d28d7cb/helpers/WebClient.php#L30) today.
