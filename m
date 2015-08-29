From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kde5 fails on 15.09
Date: Sat, 29 Aug 2015 16:40:07 +0000
Message-ID: <9522.c136008354@nixpkgs.nixlore.dev>
In-Reply-To: <9522@nixpkgs.nixlore.dev>
References: <9522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9522#issuecomment-136008354
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yochai I can tell you without looking that it causes the problem. `qt5Full` is based on Qt 5.3, but KDE 5 uses Qt 5.4. Mixing Qt versions will absolutely lead to segfaults and other bad behavior.
