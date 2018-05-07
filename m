From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 22.0.0 -> 23.0.0
Date: Mon, 07 May 2018 08:20:26 +0000
Message-ID: <40081.c386994060@nixpkgs.nixlore.dev>
In-Reply-To: <40081@nixpkgs.nixlore.dev>
References: <40081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40081#issuecomment-386994060
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40081&attempt_id=56e59523-9cde-4a5c-a348-826a3be70c6b)

Attempted: mkvtoolnix

Partial log (click to expand)
```
checking for magic_open in -lmagic... yes
checking magic.h usability... yes
checking magic.h presence... yes
checking for magic.h... yes
checking for boostlib >= 1.49.0... configure: We could not detect the boost libraries (version 1.49 or higher). If you have a staged boost library (still not installed) please specify $BOOST_ROOT in your environment and do not give a PATH to --with-boost option.  If you are sure you have boost installed, then check your version number looking in <boost/version.hpp>. See http://randspringer.de/boost for more documentation.
checking whether the Boost::System library is available... no
checking whether the Boost::Filesystem library is available... no
configure: error: The Boost Filesystem Library was not found.
builder for '/nix/store/fwn0i5zryqrr56ifsncix5nixmpk9arx-mkvtoolnix-23.0.0.drv' failed with exit code 1
error: build of '/nix/store/fwn0i5zryqrr56ifsncix5nixmpk9arx-mkvtoolnix-23.0.0.drv' failed
```
