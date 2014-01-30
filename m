From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses: add --enable-symlinks in configure flag
Date: Thu, 30 Jan 2014 07:51:18 +0000
Message-ID: <1633.c33666603@nixpkgs.nixlore.dev>
In-Reply-To: <1633@nixpkgs.nixlore.dev>
References: <1633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1633#issuecomment-33666603
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wavewave, yes, Vladimír is right. The problem is that we as a community haven't figured out how to deal best with changes that modify `stdenv` (and thus re-build virtually every single package). Submitting a pull request for this change was the right thing to do, though.
