From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] ephemeral: init at 5.1.0
Date: Sat, 18 May 2019 23:29:04 +0000
Message-ID: <61665.c493714457@nixpkgs.nixlore.dev>
In-Reply-To: <61665@nixpkgs.nixlore.dev>
References: <61665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61665#issuecomment-493714457
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On xfce+i3, typing the url of any https web page fails with the message "whoops, could not display the page". neverssl.com works fine though.

Running the application with `GIO_EXTRA_MODULES=` results in that for me.
I think maybe something isn't being wrapped properly, will find out in a second.
