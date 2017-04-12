From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add composeExtensions for composing extension functions
Date: Wed, 12 Apr 2017 13:44:43 +0000
Message-ID: <24716.c293581056@nixpkgs.nixlore.dev>
In-Reply-To: <24716@nixpkgs.nixlore.dev>
References: <24716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24716#issuecomment-293581056
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also agree with @Profpatsch that we should be adding tests to our lib functions now (see lib/tests directory).

For function tests, `lib/tests.nix` is the correct file. The `lib/tests/` folder is only set up for module tests.
