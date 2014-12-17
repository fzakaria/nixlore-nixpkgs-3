From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver contains udev
Date: Wed, 17 Dec 2014 15:51:47 +0000
Message-ID: <5371.c67342191@nixpkgs.nixlore.dev>
In-Reply-To: <5371@nixpkgs.nixlore.dev>
References: <5371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5371#issuecomment-67342191
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it's in your `ldd` output :-)

We should probably revert eef9a8ac2a30b495ff7184382ed0dbd73b3b88e4, which added udev (i.e. systemd) to `$LD_LIBRARY_PATH`.
