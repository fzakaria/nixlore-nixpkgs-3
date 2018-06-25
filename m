From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop: 0.9.514 -> 0.9.516
Date: Mon, 25 Jun 2018 01:32:02 +0000
Message-ID: <42451.c399806598@nixpkgs.nixlore.dev>
In-Reply-To: <42451@nixpkgs.nixlore.dev>
References: <42451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42451#issuecomment-399806598
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: This package recieved an update again today. I changed the pr to apply this.

As for the build failure, it fails when trying to get the translations submodule
```
Submodule 'subprojects/po' (https://gitlab.gnome.org/gnumdk/lollypop-po) registered for path 'subprojects/po'
error: key does not contain a section: .url
```

I don't get this error because I'm not familar with how fetchgit works.
@xeji Any suggestions?
