From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glava: fix glava wants to load shaders from /etc/xdg/glava
Date: Mon, 25 Nov 2019 13:44:06 +0000
Message-ID: <74052.c558161671@nixpkgs.nixlore.dev>
In-Reply-To: <74052@nixpkgs.nixlore.dev>
References: <74052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74052#issuecomment-558161671
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Current version in nixpkgs is not up to date and does not use meson to build. The author has not released a new version since last year, I will check if the latest master branch works fine once I get some feee time.

Oh, I wasn't aware there wasn't a release with the meson.build files.
In that case this fix is also acceptable, I was assuming the version  in nixpkgs already had the meson.build files as they seem to have both build systems.
