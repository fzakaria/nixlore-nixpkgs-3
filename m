From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt5.wrapQtAppsHook: wrap more than just ELF's
Date: Thu, 25 Jul 2019 23:48:38 +0000
Message-ID: <65372.c515255037@nixpkgs.nixlore.dev>
In-Reply-To: <65372@nixpkgs.nixlore.dev>
References: <65372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65372#issuecomment-515255037
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possibly something there shouldn't be wrapped, but since it's added unconditionally when using `qt5.mkDerivation` it may be difficult to figure out what.

It's not added unconditionally; set `dontWrapQtApps = true;`.
