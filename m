From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldeveloper: 17.4.1.054.0712 -> 18.2.0.183.1748
Date: Thu, 16 Aug 2018 16:16:44 +0000
Message-ID: <44624.c413601607@nixpkgs.nixlore.dev>
In-Reply-To: <44624@nixpkgs.nixlore.dev>
References: <44624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44624#issuecomment-413601607
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 I looked at bumping to 18.2, but decided to defer this for now, as sqldeveloper started using JavaFX with 18.2. (so currently wont work with openjdk anymore at all).

Personally, I'd prefer to use `openjdk`, (and add `JavaFX` support via ` OpenJFX`,) to avoid having to manually download the oracle JDK, as license disallows manual downloading, and also given there's no oraclejdk support for darwin in nixpkgs either.
