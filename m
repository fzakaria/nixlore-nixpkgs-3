From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 11:16:06 +0000
Message-ID: <36903.c372630907@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372630907
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case — what is /bin/sh in nix-build and in nix-shell? Some builds of Nix used busybox with various settings for /bin/sh that caused various problems with comparibility…
