From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to load libEGL.so using i965
Date: Thu, 08 Oct 2020 15:12:28 +0000
Message-ID: <77995.c705637235@nixpkgs.nixlore.dev>
In-Reply-To: <77995@nixpkgs.nixlore.dev>
References: <77995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77995#issuecomment-705637235
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got this issue also with `firefox` package. Moving to `firefox-bin` fixed the issue for me. (X11, intel graphics)
