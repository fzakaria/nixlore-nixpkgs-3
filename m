From: "dourvaris" <dourvaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update libmemcached osx sha256 hash
Date: Fri, 06 May 2016 07:29:47 +0000
Message-ID: <15231.c217370216@nixpkgs.nixlore.dev>
In-Reply-To: <15231@nixpkgs.nixlore.dev>
References: <15231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15231#issuecomment-217370216
X-GitHub-Login: dourvaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't see what caused it to change, the current libmemcached homebrew is: https://raw.githubusercontent.com/Homebrew/homebrew-core/master/Formula/libmemcached.rb

The only difference the current one and the one nix has defined is sha1 commits have been changed to sha256.
