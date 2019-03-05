From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnutar in the stdenv links against impure frameworks on darwin
Date: Tue, 05 Mar 2019 21:16:15 +0000
Message-ID: <56591.c469860241@nixpkgs.nixlore.dev>
In-Reply-To: <56591@nixpkgs.nixlore.dev>
References: <56591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56591#issuecomment-469860241
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah for reference here is the commit that adds it:

https://github.com/coreutils/gnulib/commit/36d719cb8d00ef417278a70c1cee37e00fc61a17

Maybe we should set it everywhere? Not sure how important these locales are.
