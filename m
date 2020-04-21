From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsass: 3.6.1 -> 3.6.3
Date: Tue, 21 Apr 2020 20:52:19 +0000
Message-ID: <82377.c617407875@nixpkgs.nixlore.dev>
In-Reply-To: <82377@nixpkgs.nixlore.dev>
References: <82377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82377#issuecomment-617407875
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I think this also most likely broke `hlibsass` (haskell bindings to libsass) and all the packages downstream.~

I was wrong. This actually fixes it. I had version of channel on my machine.
