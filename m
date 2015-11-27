From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: nix-shell with buildEnv is broken
Date: Fri, 27 Nov 2015 10:02:08 +0000
Message-ID: <11303.c160103098@nixpkgs.nixlore.dev>
In-Reply-To: <11303@nixpkgs.nixlore.dev>
References: <11303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11303#issuecomment-160103098
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me. Note that `python` is `python2.7` from your system, you should invoke `python3 -c "import numpy"`
