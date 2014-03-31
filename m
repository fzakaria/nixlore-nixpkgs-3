From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Windows/OS X cross builds generalization and cleanup.
Date: Mon, 31 Mar 2014 23:31:16 +0000
Message-ID: <1928.c39154983@nixpkgs.nixlore.dev>
In-Reply-To: <1928@nixpkgs.nixlore.dev>
References: <1928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1928#issuecomment-39154983
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this works great :)

@aszlig @edolstra: Do you think there's any chance we get cross builds(espeically mingw) with hydra. What i would like to see is building some binaries statically, and have them ready for distribution in different kinds of projects that have needs for having statically built binaries avalible. Now i have to do this with my own hydra instance. One example of this is bunch of projects that use bin-wrapper from nodejs(ex. https://github.com/yeoman/node-optipng-bin) and i've said that i can provide statically built binaries for different platforms. For now i'll be building with my own hydra instance, but it would be great if hydra.nixos.org could build such things :)
