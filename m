From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: google-chrome fails to find libpangocairo
Date: Thu, 14 Apr 2016 16:56:17 +0000
Message-ID: <14695.c210047553@nixpkgs.nixlore.dev>
In-Reply-To: <14695@nixpkgs.nixlore.dev>
References: <14695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14695#issuecomment-210047553
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left a note in 0c5ed43 as I'm not absolutely sure if adding `stdenv.cc.cc` to `makeLibraryPath` was the correct call here. If it's not, feel free to reopen and I'll fix it.
