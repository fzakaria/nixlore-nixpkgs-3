From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edbrowse: Fix compilation against newer libcurl
Date: Sun, 06 Jan 2019 22:49:34 +0000
Message-ID: <53429.c451782623@nixpkgs.nixlore.dev>
In-Reply-To: <53429@nixpkgs.nixlore.dev>
References: <53429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53429#issuecomment-451782623
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weird. the sha256 that came from nix-prefetch-url is not the same as the one I see if I or ofborg actually do the build.

`fetchpatch` normalizes the patch so that hash isn't the same as what is outputted by `nix-prefetch-url`.

@GrahamcOfBorg build edbrowse
