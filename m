From: "aragon999" <aragon999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 7.4
Date: Thu, 07 Nov 2019 07:13:11 +0000
Message-ID: <72780.c550945609@nixpkgs.nixlore.dev>
In-Reply-To: <72780@nixpkgs.nixlore.dev>
References: <72780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72780#issuecomment-550945609
X-GitHub-Login: aragon999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying the following patch, should fix the issue with `sed`:
https://github.com/php/php-src/pull/4891

Can you confirm that? I did not test it explicitly for NixOS.
