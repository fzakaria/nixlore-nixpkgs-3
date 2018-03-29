From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nox-review broken with nix-shell --pure
Date: Thu, 29 Mar 2018 06:57:31 +0000
Message-ID: <37970.c377141041@nixpkgs.nixlore.dev>
In-Reply-To: <37970@nixpkgs.nixlore.dev>
References: <37970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37970#issuecomment-377141041
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does nox-review need `LC_ALL`? Maybe it shouldn't depend on that, or define some default value for it if it needs some value for it?
