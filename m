From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice tests segfault on x86_64
Date: Mon, 30 May 2016 18:25:16 +0000
Message-ID: <15825.c222537857@nixpkgs.nixlore.dev>
In-Reply-To: <15825@nixpkgs.nixlore.dev>
References: <15825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15825#issuecomment-222537857
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [tests](http://hydra.nixos.org/build/36329621/nixlog/1/raw) are segfaulting on `x86_64`. You could install the `i686` binary as a temporary workaround.
