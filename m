From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displaylink: 1.3.52 -> 4.1.9 and refactor
Date: Sat, 17 Feb 2018 12:22:22 +0000
Message-ID: <34194.r97372934@nixpkgs.nixlore.dev>
In-Reply-To: <34194@nixpkgs.nixlore.dev>
References: <34194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34194#pullrequestreview-97372934
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't build for me; probably needs `hardeningDisable = [ "format" ];` because of kernel module errors.

Before you fix my other comments -- are you sure FHS environment is really necessary? Binary corruption can be possibly fixed with just `dontStrip = true;`.

P.S.: I don't have hardware to test this, so I rely on you saying that it works.
