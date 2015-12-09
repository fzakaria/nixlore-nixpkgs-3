From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bash-4.3: Patch 42 changed its hash
Date: Wed, 09 Dec 2015 17:20:18 +0000
Message-ID: <11512.c163330047@nixpkgs.nixlore.dev>
In-Reply-To: <11512@nixpkgs.nixlore.dev>
References: <11512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11512#issuecomment-163330047
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fxfactorial yes, until it's fixed in `master` branch that will be the result. Your installation works because it's using a binary version of bash already built with the old patch before it changed.

When you use a newer nixpkgs commit, it doesn't have a binary for bash since stdenv changed.
