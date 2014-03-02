From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: include libnss_sss.so
Date: Sun, 02 Mar 2014 20:45:10 +0000
Message-ID: <1868.c36466069@nixpkgs.nixlore.dev>
In-Reply-To: <1868@nixpkgs.nixlore.dev>
References: <1868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1868#issuecomment-36466069
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me this doesn't seem a glibc issue. The library comes from sssd (security services daemon; often it's a separate output of sssd source package). My sources: yum on Fedora and http://packages.ubuntu.com/trusty/libnss-sss.
