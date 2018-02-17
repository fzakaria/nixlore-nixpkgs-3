From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix QML designer in Qt Creator
Date: Sat, 17 Feb 2018 17:27:48 +0000
Message-ID: <34929.r97379952@nixpkgs.nixlore.dev>
In-Reply-To: <34929@nixpkgs.nixlore.dev>
References: <34929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34929#pullrequestreview-97379952
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with `NIX_PATH=nixpkgs=$PWD nix-shell -p qt5Full -p qtcreator --run qtcreator`.

Reviewed-by: bjornfor <bjornfor@users.noreply.github.com>
