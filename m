From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent build failures, .la files missing libdirs
Date: Sun, 22 Jun 2014 11:59:51 +0000
Message-ID: <3014.c46779308@nixpkgs.nixlore.dev>
In-Reply-To: <3014@nixpkgs.nixlore.dev>
References: <3014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3014#issuecomment-46779308
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat libvorbis first checks libogg with pkgconfig, otherwise it uses its own m4 to guess paths
