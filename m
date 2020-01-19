From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to load libEGL.so using i965
Date: Sun, 19 Jan 2020 15:15:41 +0000
Message-ID: <77995.c576014517@nixpkgs.nixlore.dev>
In-Reply-To: <77995@nixpkgs.nixlore.dev>
References: <77995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77995#issuecomment-576014517
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently installing the package firefox-wayland fixed the issue, even though I tried firefox with the X11 backend
