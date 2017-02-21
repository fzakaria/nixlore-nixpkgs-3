From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add trytond module dependencies
Date: Tue, 21 Feb 2017 10:12:45 +0000
Message-ID: <23038.c281300604@nixpkgs.nixlore.dev>
In-Reply-To: <23038@nixpkgs.nixlore.dev>
References: <23038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23038#issuecomment-281300604
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my NixOS box things did build cleanly after disabling tests for zope_configuration on python 3.

On darwin I was not able to build all packages via nox, mainly due to issues around the cffi package on python35, it has failing tests.
