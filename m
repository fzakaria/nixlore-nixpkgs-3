From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.testing-postgresql: init at unstable-2017-10-31
Date: Mon, 16 Nov 2020 19:38:24 +0000
Message-ID: <74716.c728280261@nixpkgs.nixlore.dev>
In-Reply-To: <74716@nixpkgs.nixlore.dev>
References: <74716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74716#issuecomment-728280261
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, conflicts resolved. I now removed `scramp` addition because it was already recently added to nixpkgs. Also, fixing of `pg800` with `scramp` input was removed because the same fix was recently done in nixpkgs. Perhaps I should've reminded about this PR earlier because now there had been duplicate work on adding `scramp` and fixing `pg800` which I had done already long time ago in this PR. But still this PR contains two new packages that would be nice to get merged.
