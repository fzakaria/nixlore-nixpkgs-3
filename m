From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update and fix beancount
Date: Sat, 28 May 2016 09:30:57 +0000
Message-ID: <15753.c222299410@nixpkgs.nixlore.dev>
In-Reply-To: <15753@nixpkgs.nixlore.dev>
References: <15753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15753#issuecomment-222299410
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

google appengine needs webob in 0.9. If you add this as package (to the version 1.5.1 which is already in pythonPackages, it needs antlr-python-runtime ... deeper down the rabbit hole.

Seems like this is a whole bunch of unpackaged and outofdate things and I cannot wrap my head around it right now.
