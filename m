From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monthly update for Gambit and Gerbil
Date: Wed, 04 Apr 2018 11:23:09 +0000
Message-ID: <38365.c378566829@nixpkgs.nixlore.dev>
In-Reply-To: <38365@nixpkgs.nixlore.dev>
References: <38365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38365#issuecomment-378566829
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will merge and update.

Is it alright to use stdenv.lib.platforms.unix rather than stdenv.lib.platforms.linux if I didn't try on Darwin? Is there Windows support? Gambit runs on Windows, though I haven't tried my recipe there either. Are there test machines I can use somewhere? Or test machines as part of the CI infrastructure?
