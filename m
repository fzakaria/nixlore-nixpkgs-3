From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] kdepim: init at 16.04.2
Date: Tue, 28 Jun 2016 13:25:07 +0000
Message-ID: <16537.c229047546@nixpkgs.nixlore.dev>
In-Reply-To: <16537@nixpkgs.nixlore.dev>
References: <16537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16537#issuecomment-229047546
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For kdepim v16.04 we need QtWebKit. This is no longer supported by Qt Company for Qt 5.6, but it's still available and still compiles.

https://marc.info/?l=kde-pim&m=146710943012618&w=2
