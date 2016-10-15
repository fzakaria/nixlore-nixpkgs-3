From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade default gcc to 6.x
Date: Sat, 15 Oct 2016 02:56:37 +0000
Message-ID: <19456.c253958431@nixpkgs.nixlore.dev>
In-Reply-To: <19456@nixpkgs.nixlore.dev>
References: <19456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19456#issuecomment-253958431
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we really need a separate branch with all the merge work it implies?
Wouldn't it be possible to only have a jobset that overrides `gcc = gcc6` but uses `master`?

If we _fix_ a package for gcc6, it should not break gcc5.
