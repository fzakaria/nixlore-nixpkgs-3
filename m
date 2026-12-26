From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] allegro5: fix build with clang 23, fix useSDL option
Date: Sat, 26 Dec 2026 11:31:32 +0000
Message-ID: <607602.c8091903787@nixpkgs.nixlore.dev>
In-Reply-To: <607602@nixpkgs.nixlore.dev>
References: <607602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607602#issuecomment-8091903787
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sbclPackages.cl-liballegro-nuklear` has never built on darwin. It was blocked by allegro5 before, and now fails with its own linker error.
