From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate to Python 3 as default install
Date: Fri, 14 Oct 2016 09:26:26 +0000
Message-ID: <18185.c253751980@nixpkgs.nixlore.dev>
In-Reply-To: <18185@nixpkgs.nixlore.dev>
References: <18185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18185#issuecomment-253751980
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! So to identify leftover todos we have to take following closures and check what depends on Python2 and upgrade libs to Python3 (or identify them if they don't):

http://hydra.nixos.org/eval/1297209?filter=closures&compare=1297083&full=
