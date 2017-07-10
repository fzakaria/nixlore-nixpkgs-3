From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p qt5.qtbase drops files into my current directory
Date: Mon, 10 Jul 2017 16:44:47 +0000
Message-ID: <27174.c314164613@nixpkgs.nixlore.dev>
In-Reply-To: <27174@nixpkgs.nixlore.dev>
References: <27174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27174#issuecomment-314164613
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The temporary prefix is supposed be in $TMP created using mktemp -d, which should always be writable. I don't know why it is created in your current directory.

@ttuegel So for you, `nix-shell -p qt5.qtbase` doesn't create the mentioned directory in `$PWD`?
