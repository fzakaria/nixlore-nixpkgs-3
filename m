From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Fri, 29 Dec 2017 01:11:32 +0000
Message-ID: <33106.c354383256@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354383256
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ruby code seems to have been doing the same thing:

https://github.com/NixOS/nixpkgs/blob/09bae7cb706bf37f2da1e4d49c38e6bc78efb611/pkgs/build-support/build-fhs-userenv/chroot-user.rb#L168

https://github.com/ruby/ruby/blob/v2_5_0/lib/fileutils.rb#L571
