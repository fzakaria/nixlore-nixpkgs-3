From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [stable/17.09] system-config-printer: fix python path
Date: Sat, 25 Nov 2017 19:31:00 +0000
Message-ID: <32023.c346960952@nixpkgs.nixlore.dev>
In-Reply-To: <32023@nixpkgs.nixlore.dev>
References: <32023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32023#issuecomment-346960952
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting I'm curious how @GrahamcOfBorg (@grahamc) could eval the expression then... `pysmbc` should have been removed. I thought I did that while re-basing it - since I actually tested it on a spare notebook. Feel free to push a commit removing that package reference.

(cc @bjornfor)
