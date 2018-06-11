From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: taffybar-1.0.2: gcc command line is too long because of repeated flags
Date: Mon, 11 Jun 2018 00:47:00 +0000
Message-ID: <40013.c396095507@nixpkgs.nixlore.dev>
In-Reply-To: <40013@nixpkgs.nixlore.dev>
References: <40013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40013#issuecomment-396095507
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone enlighten me what `strictDeps` does exactly? I’ve just done the following to my nixpkgs tree: https://github.com/angerman/nixpkgs/commit/461b7bb9813a50a43b434f1cfa6f50abf133fba8

Which stops haskell packages from generating `$out/lib` folders.
