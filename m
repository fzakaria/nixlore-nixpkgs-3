From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reproduce a Hydra build
Date: Mon, 25 Apr 2016 08:25:59 +0000
Message-ID: <14866.c214204164@nixpkgs.nixlore.dev>
In-Reply-To: <14866@nixpkgs.nixlore.dev>
References: <14866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14866#issuecomment-214204164
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure. Maybe you need to setup `build-sandbox-paths` as well. NixOS generates them automatically.

The "chroot" strings are deprecated, really, and should be replaced by "sandbox". Still, the old aliases are supposed to work, unless I've made a mistake when implementing that.
