From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Mon, 08 Jul 2019 19:18:25 +0000
Message-ID: <64453.c509356422@nixpkgs.nixlore.dev>
In-Reply-To: <64453@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#issuecomment-509356422
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maintainers please note: Currently although the build succeeds, I can't use this package to build [qtutilities](https://github.com/Martchus/qtutilities), because of an issue with making this package split to multiple outputs - the `.cmake` files end up in the default `out` output's directory and not in the `dev` output's directory. I'm working on a fix for that now.
