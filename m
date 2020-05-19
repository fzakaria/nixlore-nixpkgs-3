From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: fix build
Date: Tue, 19 May 2020 01:33:24 +0000
Message-ID: <88111.c630522594@nixpkgs.nixlore.dev>
In-Reply-To: <88111@nixpkgs.nixlore.dev>
References: <88111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88111#issuecomment-630522594
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @jtojnar @Ericson2314 were talking about this on `#nixos-dev`

Do you know have any idea what a fix would be to make this work with `autoreconfHook`? Presumably some packages might need patching due to the unavailability of a binary `configure` generated with an older version of autoconf.
