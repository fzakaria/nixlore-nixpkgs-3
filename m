From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] del mesa-darwin: fossil (2012 version)
Date: Sun, 08 Jul 2018 19:51:34 +0000
Message-ID: <43145.c403312303@nixpkgs.nixlore.dev>
In-Reply-To: <43145@nixpkgs.nixlore.dev>
References: <43145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43145#issuecomment-403312303
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understood the message: "we need to get latest mesa build on macOS before we can start" deleting it?

Yes - the problem right now is that mesa-darwin is still used in a few places (mostly xorg stuff). It definitely should be removed because it is unmaintained & out of date but we don't have a good alternative yet.
