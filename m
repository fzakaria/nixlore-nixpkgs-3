From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anydesk 5.2.2 fails to start
Date: Wed, 26 Feb 2020 03:20:08 +0000
Message-ID: <81074.c591218093@nixpkgs.nixlore.dev>
In-Reply-To: <81074@nixpkgs.nixlore.dev>
References: <81074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81074#issuecomment-591218093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only thing I could think of is that I have `hardware.opengl.driSupport32Bit = true;` in my configuration.nix. Which will expose `/run/opengl-driver-32`

do you mind doing `ls /run` ?
