From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leocad: 17.02 -> 17.07
Date: Sat, 30 Dec 2017 01:00:58 +0000
Message-ID: <33193.c354518707@nixpkgs.nixlore.dev>
In-Reply-To: <33193@nixpkgs.nixlore.dev>
References: <33193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33193#issuecomment-354518707
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be more complicated than that, qmake file has set platform to build for (`linux-g++`), so no Darwin build :-(
