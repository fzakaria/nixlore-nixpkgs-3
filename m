From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools: configure.ac:62: error: required file './ltmain.sh' not found
Date: Mon, 20 Jul 2015 18:17:38 +0000
Message-ID: <8905.c122972709@nixpkgs.nixlore.dev>
In-Reply-To: <8905@nixpkgs.nixlore.dev>
References: <8905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8905#issuecomment-122972709
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that it worked previously when shebang in libtoolize was patched to point to nix-built bash, but now it's "#!/bin/sh". Why's that?
