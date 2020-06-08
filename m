From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Docker-related cross-compilation fixes
Date: Mon, 08 Jun 2020 16:24:43 +0000
Message-ID: <68900.c640733561@nixpkgs.nixlore.dev>
In-Reply-To: <68900@nixpkgs.nixlore.dev>
References: <68900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68900#issuecomment-640733561
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i ran into this issue today and got it building with the help of @Mic92.
he advised to convert the package to use `buildGoPackage`.

this is the diff i ended up with: https://gist.github.com/betaboon/b0f7d8311297fe6ae6e751783c876272
