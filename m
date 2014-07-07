From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium plugins are broken
Date: Mon, 07 Jul 2014 09:48:50 +0000
Message-ID: <2799.c48159374@nixpkgs.nixlore.dev>
In-Reply-To: <2799@nixpkgs.nixlore.dev>
References: <2799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2799#issuecomment-48159374
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could turn `chromium*Wrapper` into an alias of `chromium*` and turn on all the plugins that are available as PPAPI plugins and if the user has choosen to enable a plugin that's NSAPI-only we could display some error/warning.

The question is: Should it be just a warning or an error?
