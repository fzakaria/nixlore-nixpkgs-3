From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issues with GNOME 3 and Nvidia EGLStream
Date: Fri, 24 Sep 2021 18:45:47 +0000
Message-ID: <75131.c926847373@nixpkgs.nixlore.dev>
In-Reply-To: <75131@nixpkgs.nixlore.dev>
References: <75131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75131#issuecomment-926847373
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I can confirm the different `egl-wayland` results. When I override nvidia's `egl-wayland` with our "upstream" one, I get more info in `gnome-settings`, but I'm not sure if there are other functional differences. Not sure what I would've expected, but it nags me that there's a difference.
