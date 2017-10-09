From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.django: make gdal support optional
Date: Mon, 09 Oct 2017 19:00:36 +0000
Message-ID: <30254.c335256008@nixpkgs.nixlore.dev>
In-Reply-To: <30254@nixpkgs.nixlore.dev>
References: <30254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30254#issuecomment-335256008
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks good to me. It is reasonable to (massively) reduce the closure size since everyone do not require gdal.

Having some documentation could be appreciated.
