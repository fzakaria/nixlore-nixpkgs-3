From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma's Breeze icon theme does not work in some applications
Date: Sat, 12 Dec 2015 00:01:25 +0000
Message-ID: <10758.c164084641@nixpkgs.nixlore.dev>
In-Reply-To: <10758@nixpkgs.nixlore.dev>
References: <10758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10758#issuecomment-164084641
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It _is_ an SVG issue. Installing `qtsvg` into the environment provides a plugin, and then all Qt applications can load the Breeze icons. Now, I need to figure out the equivalent for GTK 2 and GTK 3.
