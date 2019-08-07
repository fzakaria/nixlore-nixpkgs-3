From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix build
Date: Wed, 07 Aug 2019 17:20:13 +0000
Message-ID: <66229.c519191129@nixpkgs.nixlore.dev>
In-Reply-To: <66229@nixpkgs.nixlore.dev>
References: <66229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66229#issuecomment-519191129
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's been wrapped there since initial packaging 10 years ago a4473b820, I'm assuming because https://github.com/kovidgoyal/calibre/tree/master/setup looks a bit extreme.
But :+1: on an overhaul, MAGICK_INC etc look unused as well.
