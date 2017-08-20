From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-1.5.14 hangs during build (lt-emoji-parser never finishes)
Date: Sun, 20 Aug 2017 14:10:26 +0000
Message-ID: <28404.c323587335@nixpkgs.nixlore.dev>
In-Reply-To: <28404@nixpkgs.nixlore.dev>
References: <28404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28404#issuecomment-323587335
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt b590b82: @svanderburg why was this backported to 17.03, were there security fixes or any other larger issue? Otherwise I'd prefer reverting this, as this obviously is causing some issues..

Wrt 38625a8: we had the same issue that is occuring now, as the emoji handling broke due to a emojione update and ibus changed the build to not use that anymore with this version update.
