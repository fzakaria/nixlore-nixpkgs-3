From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtbase depends on mariadb-server
Date: Sat, 28 Dec 2019 10:49:14 +0000
Message-ID: <69257.c569406107@nixpkgs.nixlore.dev>
In-Reply-To: <69257@nixpkgs.nixlore.dev>
References: <69257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69257#issuecomment-569406107
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just re-checked quickly.  The dependency still holds on 19.09 but not on master anymore.  `du` size of `qt5.qtbase`: 460 MiB on 19.09, 180 MiB on master.
