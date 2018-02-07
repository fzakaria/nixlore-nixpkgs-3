From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: add libcxx to default LDFLAGS and CPPFLAGS on Darwin
Date: Wed, 07 Feb 2018 00:23:28 +0000
Message-ID: <34651.c363612672@nixpkgs.nixlore.dev>
In-Reply-To: <34651@nixpkgs.nixlore.dev>
References: <34651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34651#issuecomment-363612672
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it better to add `NIX_LDFLAGS` to R's `LDFLAGS` and `NIX_CFLAGS_COMPILE` to R's `CPPFLAGS`? See https://github.com/NixOS/nixpkgs/issues/34615#issuecomment-363609536
