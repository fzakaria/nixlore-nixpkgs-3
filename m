From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix does not build on Darwin
Date: Tue, 17 Sep 2019 15:54:21 +0000
Message-ID: <68928.c532283968@nixpkgs.nixlore.dev>
In-Reply-To: <68928@nixpkgs.nixlore.dev>
References: <68928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68928#issuecomment-532283968
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it would help to use gcc. Try setting `stdenv = pkgs.stdenvGcc` in your override.
