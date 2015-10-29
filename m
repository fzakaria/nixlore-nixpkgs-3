From: "shunxing" <shunxing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing dependencies from python package
Date: Thu, 29 Oct 2015 15:57:46 +0000
Message-ID: <10693.c152224986@nixpkgs.nixlore.dev>
In-Reply-To: <10693@nixpkgs.nixlore.dev>
References: <10693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10693#issuecomment-152224986
X-GitHub-Login: shunxing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we use nix-shell it means that we create a shell where there is only flask, but does it mean that we have to create a shell with all libraries that we need everytime ? Can't we "append" flask to our current environment?

If it is the only solution, I got a clone of this repository on my machine, how could I fetch my directory with nix-shell, like I did with nix-env?
