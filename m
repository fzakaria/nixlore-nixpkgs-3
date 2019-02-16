From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtconnectivity: fix darwin build
Date: Sat, 16 Feb 2019 23:40:53 +0000
Message-ID: <55910.c464400227@nixpkgs.nixlore.dev>
In-Reply-To: <55910@nixpkgs.nixlore.dev>
References: <55910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55910#issuecomment-464400227
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Yeah, that was the problem, now fixed.

@GrahamcOfBorg build qt56.qtconnectivity
@GrahamcOfBorg build qt59.qtconnectivity
@GrahamcOfBorg build qt511.qtconnectivity
