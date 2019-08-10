From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: fix QT wrapping
Date: Sat, 10 Aug 2019 11:59:14 +0000
Message-ID: <66322.r273423111@nixpkgs.nixlore.dev>
In-Reply-To: <66322@nixpkgs.nixlore.dev>
References: <66322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66322#pullrequestreview-273423111
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and executes for me. I inspected the wrappers on the binaries and they have the arguments from `wrapQtAppsHook`.

Reviewed-by: worldofpeace <worldofpeace@users.noreply.github.com>
