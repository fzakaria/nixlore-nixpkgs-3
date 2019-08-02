From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spidermonkey_{38,60}: fix cross compilation
Date: Fri, 02 Aug 2019 11:56:31 +0000
Message-ID: <65758.c517673165@nixpkgs.nixlore.dev>
In-Reply-To: <65758@nixpkgs.nixlore.dev>
References: <65758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65758#issuecomment-517673165
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg build spidermonkey_38 spidermonkey_60 elinks mediatomb pkgsCross.aarch64-multiplatform.spidermonkey_38 pkgsCross.aarch64-multiplatform.spidermonkey_60
