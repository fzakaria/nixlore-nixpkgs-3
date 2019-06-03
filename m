From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make a libpq package
Date: Mon, 03 Jun 2019 08:25:41 +0000
Message-ID: <61580.c498161755@nixpkgs.nixlore.dev>
In-Reply-To: <61580@nixpkgs.nixlore.dev>
References: <61580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-498161755
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote "splitting" but in fact I just want a separate top-level attribute for libpq. Which should be `libpq = postgresql_latest.lib;`. So I'm all for multiple outputs, just `libpq` deserves a separate reference.
