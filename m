From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Require 2FA for all committers
Date: Tue, 03 Jul 2018 20:26:03 +0000
Message-ID: <42761.c402282201@nixpkgs.nixlore.dev>
In-Reply-To: <42761@nixpkgs.nixlore.dev>
References: <42761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42761#issuecomment-402282201
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The point is to have at least some second factor.  Most phones surely aren't terribly hard to compromise as well, but two different factors are just harder than one.  If you want even better security cheaply, I suppose you'd go for a U2F token.  AFAIK the second factor is only used once a very long time on each device, so it should normally be not much extra hassle.  It has worked well for me for a long time and on multiple providers (not just GitHub).
