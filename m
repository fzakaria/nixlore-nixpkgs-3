From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix xorg glx missing lib regression
Date: Tue, 24 Feb 2015 10:51:26 +0000
Message-ID: <6546.c75735656@nixpkgs.nixlore.dev>
In-Reply-To: <6546@nixpkgs.nixlore.dev>
References: <6546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6546#issuecomment-75735656
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GTK 2 is still the default GTK in Nixpkgs, so in the interest of reducing closure size, it's better to use GTK 2 at the moment.
