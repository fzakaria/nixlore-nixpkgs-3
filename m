From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipp: init at 1.2.3
Date: Wed, 04 Sep 2019 10:39:41 +0000
Message-ID: <68007.rc320690220@nixpkgs.nixlore.dev>
In-Reply-To: <68007.rc320677395@nixpkgs.nixlore.dev>
References: <68007@nixpkgs.nixlore.dev> <68007.rc320677395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68007#discussion_r320690220
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/clipp/clipp.pc b/pkgs/development/libraries/clipp/clipp.pc
> @@ -0,0 +1,9 @@
> +prefix=@out@

I'm offering it upstream (https://github.com/muellan/clipp/pull/33), but it's not accepted yet. If the next release provides pkg-config support I'll update and remove it from nixpkgs.
