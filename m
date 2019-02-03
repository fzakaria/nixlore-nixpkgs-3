From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fortune-mod update from 1.99.1 to 2.6.2
Date: Sun, 03 Feb 2019 09:00:44 +0000
Message-ID: <55107.c460034652@nixpkgs.nixlore.dev>
In-Reply-To: <55107@nixpkgs.nixlore.dev>
References: <55107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55107#issuecomment-460034652
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shlomif/fortune-mod/blob/master/fortune-mod/cmake/shlomif_common_bootstrap.cmake#L8
this file will need to be fetched using `fetchurl` and then copied to the right spot in `preConfigure`
