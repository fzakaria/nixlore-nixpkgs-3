From: "agbrooks" <agbrooks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.tcltls doesn't seem to work / add tcl.withPackages
Date: Fri, 21 May 2021 22:13:07 +0000
Message-ID: <38406.c846288463@nixpkgs.nixlore.dev>
In-Reply-To: <38406@nixpkgs.nixlore.dev>
References: <38406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38406#issuecomment-846288463
X-GitHub-Login: agbrooks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _would_ be fixed, except that the `tcltls` package depends on an insecure version of `openssl` and won't build. I'm going to put together a PR that should fix that.
