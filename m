From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt5: 5.12.7 -> 5.14.2
Date: Thu, 30 Jul 2020 11:50:34 +0000
Message-ID: <84232.c666318656@nixpkgs.nixlore.dev>
In-Reply-To: <84232@nixpkgs.nixlore.dev>
References: <84232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84232#issuecomment-666318656
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is getting really confusing :smile:
Qt 5.12.x and PyQtWebEngine 5.15 => Works
Qt 5.14.x and PyQtWebEngine 5.15 => Doesn't work
Qt 5.15.x and PyQtWebEngine 5.15 => Works
Thanks @The-Compiler for pointing us to that mailing list entry. I will add the patch you posted there.
