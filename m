From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not know how to unpack source archive ...
Date: Fri, 10 Nov 2017 03:08:32 +0000
Message-ID: <31464.c343362342@nixpkgs.nixlore.dev>
In-Reply-To: <31464@nixpkgs.nixlore.dev>
References: <31464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31464#issuecomment-343362342
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thqt's helpful thanks ! how would you advise me to proceed ? have luarocks install an unpackCmdHook like this one ?
https://github.com/NixOS/nixpkgs/blob/84fb41dd2698321b3ab3b04b5620cad2796f7eef/pkgs/tools/archivers/p7zip/setup-hook.sh#L1-L5
or should I just override unpackCmd in buildLuaPackage (in my fork). Like python it's possible that buildLuaPackage ends up dealing with several kinds of lua packages so the first solution seems more sexy to me but maybe there are other suggestions.
