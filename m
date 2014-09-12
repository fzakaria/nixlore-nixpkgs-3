From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build poppler
Date: Fri, 12 Sep 2014 11:36:58 +0000
Message-ID: <4029.c55391378@nixpkgs.nixlore.dev>
In-Reply-To: <4029@nixpkgs.nixlore.dev>
References: <4029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4029#issuecomment-55391378
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0ral yes probably cmake hardcodes /bin/qmake-qt4 as a possible path lookup. To make it work without a chroot, --disable-qt4 should be passed to poppler configure.
