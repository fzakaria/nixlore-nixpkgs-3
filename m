From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Disable tests for zope.configuration on Python3.6
Date: Tue, 21 Feb 2017 22:11:19 +0000
Message-ID: <21672.c281498384@nixpkgs.nixlore.dev>
In-Reply-To: <21672@nixpkgs.nixlore.dev>
References: <21672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21672#issuecomment-281498384
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uups, think I duplicated this one https://github.com/NixOS/nixpkgs/pull/23038/files#diff-2afbba83e1b14f9e0c304c769831a0e2R27596

Problem exists on python3 in general, tried python3.4, 3.5 and 3.6, all showed the issue for zope configuration.
