From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gsconnect: init at 20
Date: Sun, 23 Sep 2018 11:34:52 +0000
Message-ID: <47059.c423809922@nixpkgs.nixlore.dev>
In-Reply-To: <47059@nixpkgs.nixlore.dev>
References: <47059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47059#issuecomment-423809922
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've installed the firefox extension gsconnect and that doesn't connect either.
> 
> Did you try `(pkgs.firefox.override { extraNativeMessagingHosts = [ pkgs.gnomeExtensions.gsconnect ]; })`?

Nope, I had not. But now I have and it seems to work. Thanks :)
