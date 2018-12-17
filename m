From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.scrapy is broken
Date: Mon, 17 Dec 2018 00:15:15 +0000
Message-ID: <52229.c447689690@nixpkgs.nixlore.dev>
In-Reply-To: <52229@nixpkgs.nixlore.dev>
References: <52229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52229#issuecomment-447689690
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is because the current Scrapy release (1.5.1) does not support python3.7; Scrapy master has python 3.7 support https://github.com/scrapy/scrapy/pull/3326; maybe you can ask upstream to make release
