From: "javier-martinez-palmer" <javier-martinez-palmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to install pyside with nix on osx sierra
Date: Tue, 09 May 2017 06:47:02 +0000
Message-ID: <25619.c300076224@nixpkgs.nixlore.dev>
In-Reply-To: <25619@nixpkgs.nixlore.dev>
References: <25619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25619#issuecomment-300076224
X-GitHub-Login: javier-martinez-palmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing pip, wheel, setuptools and qt and using pip to install pyside gives the same error. In case this helps anyone. 

As a side note, I also had to fix some rights under the /nix folder. Suddenly I got no rights to write or remove some files ( nix-collect-garbage -d. and nix-env -i were failing because of that)
