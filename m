From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A sensible config.cache in our stdenv to speed up autoconf builds?
Date: Thu, 08 Apr 2021 04:57:59 +0000
Message-ID: <14586.c815446340@nixpkgs.nixlore.dev>
In-Reply-To: <14586@nixpkgs.nixlore.dev>
References: <14586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14586#issuecomment-815446340
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is closed, but I think this would be a good first issue for someone contributing to Nixpkgs beyond packaging. Extensive benchmarking or great effort shouldn't be necessary - even a single entry in config.cache will speed up many builds, and it's just a matter of creating that file in the appropriate location.
