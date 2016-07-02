From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten toolchain
Date: Sat, 02 Jul 2016 23:19:36 +0000
Message-ID: <16208.c230126755@nixpkgs.nixlore.dev>
In-Reply-To: <16208@nixpkgs.nixlore.dev>
References: <16208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16208#issuecomment-230126755
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need this part from libz for it to build for some reason on Darwin:

https://github.com/NixOS/nixpkgs/blob/39ebb01d6e8d19b042fe65d303234d0db27877eb/pkgs/development/libraries/zlib/default.nix#L16-21
