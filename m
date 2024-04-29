From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Mon, 29 Apr 2024 15:55:16 +0000
Message-ID: <79303.c2083098830@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-2083098830
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While I understand the arguments for not using `NIX_CFLAGS_COMPILE` in recipes, I do not think it should be removed

I don't think anybody is suggesting for this feature to be removed.

The idea is that if there's a clean way to pass an option to the build system, that should be the default.
