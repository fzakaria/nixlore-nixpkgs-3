From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ncurses: fix includedir setting
Date: Tue, 10 Dec 2013 19:03:33 +0000
Message-ID: <1343.c30257143@nixpkgs.nixlore.dev>
In-Reply-To: <1343@nixpkgs.nixlore.dev>
References: <1343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1343#issuecomment-30257143
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Ah, yes it does. @Phreedom pointed out to me on IRC that I could just do `nix-build -A stdenv` to check whether it touches stdenv. Doh!

Rebased and pushed to stdenv-updates.

(Oh, this pull looks quite messed up now that I rebased my branch on top of stdenv-updates!)
