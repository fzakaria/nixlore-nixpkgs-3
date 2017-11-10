From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: do not know how to unpack source archive ...
Date: Fri, 10 Nov 2017 02:59:10 +0000
Message-ID: <31464.c343361096@nixpkgs.nixlore.dev>
In-Reply-To: <31464@nixpkgs.nixlore.dev>
References: <31464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31464#issuecomment-343361096
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error without the message is returned from here: https://github.com/NixOS/nixpkgs/blob/84fb41dd2698321b3ab3b04b5620cad2796f7eef/pkgs/stdenv/generic/setup.sh#L607-L617
As you can see, only a few extensions are supported by default. Here is how to support a new extension: https://github.com/NixOS/nixpkgs/blob/84fb41dd2698321b3ab3b04b5620cad2796f7eef/pkgs/tools/archivers/p7zip/setup-hook.sh#L1-L5
