From: "nc6" <nc6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Enable multiple outputs for haskell packages.
Date: Mon, 21 Aug 2017 11:35:51 +0000
Message-ID: <27209.c323721261@nixpkgs.nixlore.dev>
In-Reply-To: <27209@nixpkgs.nixlore.dev>
References: <27209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27209#issuecomment-323721261
X-GitHub-Login: nc6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I've disabled a separate bin output for the handful of packages which seem broken for it, and hopefully resolved the last issue with old versions of cabal. Luckily neither of these changes require a rebuild of the world, so should be fast to test.

Everything else failing seems to be on unrelated issues (e.g. missing dependencies).
