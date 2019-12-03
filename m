From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Tue, 03 Dec 2019 08:56:14 +0000
Message-ID: <56338.c561065476@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-561065476
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuzen-py vim-plug implementation just passes absolute paths of plugins, so it basically does this: https://github.com/junegunn/vim-plug/blob/93b702512d07bcad4c0d47913db587febe8cc054/doc/plug.txt#L178-L179
There's no support for parameters (e.g. `for` or `on`), but it's not too hard to add that
