From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: 0.19.6 -> 0.19.7
Date: Sun, 21 Feb 2016 18:03:36 +0000
Message-ID: <13145.c186875252@nixpkgs.nixlore.dev>
In-Reply-To: <13145@nixpkgs.nixlore.dev>
References: <13145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13145#issuecomment-186875252
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiled sonata which uses gtk3, ran `LANG=de_DE.utf8 LC_CTYPE= sonata` and got proper German in the UI. I'm not 100% sure this exercises gettext+xml or how to find a program that does.

Is this good enough for testing ?
