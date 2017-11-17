From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: I'm having problems starting dropbox
Date: Fri, 17 Nov 2017 15:36:46 +0000
Message-ID: <31060.c345276981@nixpkgs.nixlore.dev>
In-Reply-To: <31060@nixpkgs.nixlore.dev>
References: <31060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31060#issuecomment-345276981
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Removing ~/Dropbox and ~/.dropbox has no effect.

@simendsjo Have you also removed `~/.dropbox-dist`? This is really the important one, because this is where Dropbox installs itself.
