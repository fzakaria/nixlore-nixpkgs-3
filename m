From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gource broken on MacOS, looking for 'Foundation/Foundation.h'
Date: Mon, 27 Nov 2017 15:11:40 +0000
Message-ID: <32105.c347211493@nixpkgs.nixlore.dev>
In-Reply-To: <32105@nixpkgs.nixlore.dev>
References: <32105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32105#issuecomment-347211493
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try adding Foundation as a dependency and see it it is works? See for example here: https://github.com/NixOS/nixpkgs/blob/676b2ef431fb6bd047b23cedac2bed0d58997c47/pkgs/development/compilers/mono/generic.nix#L17
