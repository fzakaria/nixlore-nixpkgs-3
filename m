From: "ruediger" <ruediger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octave: Update to 3.8.2.
Date: Fri, 29 Aug 2014 14:45:13 +0000
Message-ID: <3859.c53885084@nixpkgs.nixlore.dev>
In-Reply-To: <3859@nixpkgs.nixlore.dev>
References: <3859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3859#issuecomment-53885084
X-GitHub-Login: ruediger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also: Why is it marked as `platforms = with stdenv.lib.platforms; linux;`? It should work on many platforms including *BSD, Windows, OS X.
