From: "mikefaille" <mikefaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between gotools and coreutils
Date: Thu, 16 Nov 2017 01:03:01 +0000
Message-ID: <31708.c344781293@nixpkgs.nixlore.dev>
In-Reply-To: <31708@nixpkgs.nixlore.dev>
References: <31708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31708#issuecomment-344781293
X-GitHub-Login: mikefaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin 
I dont retrieve `link` in official gotools documentation : 
https://godoc.org/golang.org/x/tools

in debian's gotools pkg : 
https://packages.debian.org/sid/amd64/golang-golang-x-tools/filelist

In centos gotools pkg (nor in fedora 26 one too) : 
https://centos.pkgs.org/7/epel-x86_64/golang-googlecode-tools-devel-0-1.0.hgd32b5854c941.el7.noarch.rpm.html

Then, I asking myself, do we really need `link` from gotools ? I will search little bit deeper.
