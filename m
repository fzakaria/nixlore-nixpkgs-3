From: "rebeka-catalina" <rebeka-catalina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undefined variable 'placeholder' after pipewire cleanup
Date: Sun, 01 Apr 2018 14:23:51 +0000
Message-ID: <38285.c377790289@nixpkgs.nixlore.dev>
In-Reply-To: <38285@nixpkgs.nixlore.dev>
References: <38285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38285#issuecomment-377790289
X-GitHub-Login: rebeka-catalina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW: can't switch to nixpkgs because download fails:

error: unable to download
‘https://nixos.org/channels/nixpkgs/nixexprs.tar.bz2’: HTTP response
code said error (22)

A manual test with wget:

$ wget https://nixos.org/channels/nixpkgs
--2018-04-01 16:19:45--  https://nixos.org/channels/nixpkgs
Resolving nixos.org... 54.217.220.47
Connecting to nixos.org|54.217.220.47|:443... connected.
HTTP request sent, awaiting response... 404 Not Found
2018-04-01 16:19:45 ERROR 404: Not Found.
