From: "NicolasPetton" <NicolasPetton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot run phantomjs
Date: Tue, 31 May 2016 11:26:11 +0000
Message-ID: <15719.c222661586@nixpkgs.nixlore.dev>
In-Reply-To: <15719@nixpkgs.nixlore.dev>
References: <15719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15719#issuecomment-222661586
X-GitHub-Login: NicolasPetton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou I get the same result when installed using `phantomjs2`.
It turns out that phantomjs 2.1.7 is available as a npm package (`nodePackages.phantomjs`), which is the package that I was using.

I don't see why we should keep both, I think I'll send a PR to remove it from `nodePackages`.

Then I still get (with the same `hello.js`):
