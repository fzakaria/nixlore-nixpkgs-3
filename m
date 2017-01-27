From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox crashes on first run
Date: Fri, 27 Jan 2017 15:42:54 +0000
Message-ID: <21148.c275695729@nixpkgs.nixlore.dev>
In-Reply-To: <21148@nixpkgs.nixlore.dev>
References: <21148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21148#issuecomment-275695729
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, now we are getting somewhere! It looks like a known issue that Dropbox does not work under PaX. We apparently need to set some [flags](https://github.com/nning/linux-pax-flags/blob/master/simple.conf#L52) but I don't know how to do that. Maybe someone who knows more about PaX?
