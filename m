From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose minimum required Nix version.
Date: Wed, 25 Nov 2015 03:15:04 +0000
Message-ID: <11250.c159475264@nixpkgs.nixlore.dev>
In-Reply-To: <11250@nixpkgs.nixlore.dev>
References: <11250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11250#issuecomment-159475264
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra First, I'm not even sure if I'm doing it the right way. Please forgive me for that.

Anyway, the motivation is to have apps/libs that use Nixpkgs use that requirement prior to loading it.. In that way, it is ensured that that version is met before going through the rest of the code. An example of such an application is [try-reflex](https://github.com/ebzzry/try-reflex/tree/dev).
