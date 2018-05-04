From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: Setup.hs should not be compiled with the same pkgdb as the package itself
Date: Fri, 04 May 2018 08:18:04 +0000
Message-ID: <39646.c386534186@nixpkgs.nixlore.dev>
In-Reply-To: <39646@nixpkgs.nixlore.dev>
References: <39646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39646#issuecomment-386534186
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dunno ... the alternative to "one derivation per component" is "multiple outputs", and that approach is already somewhat popular and accepted in Nixpkgs.
