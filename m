From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Gradle-based applications
Date: Wed, 19 Jun 2019 21:51:00 +0000
Message-ID: <17342.c503760141@nixpkgs.nixlore.dev>
In-Reply-To: <17342@nixpkgs.nixlore.dev>
References: <17342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17342#issuecomment-503760141
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reworked `gradle2nix` to use the Gradle Tooling API, so the implementation is a bit cleaner.

- It's now compatible with Gradle 4.4 and up, with a test suite for regressions.
- I've added some rudimentary support for included builds and `buildSrc`, but I haven't gotten around to testing it.
