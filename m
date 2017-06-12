From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lifelines: init at unstable-2019-05-07
Date: Mon, 12 Jun 2017 21:57:38 +0000
Message-ID: <26537.c307945303@nixpkgs.nixlore.dev>
In-Reply-To: <26537@nixpkgs.nixlore.dev>
References: <26537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26537#issuecomment-307945303
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can do `hardeningDisable = [ "format" ]` or `NIX_CFLAGS_COMPILE = "-Wno-error=format-security"`.

More generally, having `unstable` after the date seems inappropriate; unstable is more akin to a namespace than a part of the version string.
