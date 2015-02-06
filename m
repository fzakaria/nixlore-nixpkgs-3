From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex loads very slowly when dynamically linked
Date: Fri, 06 Feb 2015 09:06:11 +0000
Message-ID: <4239.c73206656@nixpkgs.nixlore.dev>
In-Reply-To: <4239@nixpkgs.nixlore.dev>
References: <4239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4239#issuecomment-73206656
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching git-annex over to haskell-ng lost this fix and reintroduced the problem.

(I don't get haskell's arcane build setup, or else I'd've submitted a hopefully trivial patch.)
