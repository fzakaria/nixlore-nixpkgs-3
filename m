From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] notmuch: set emacs off by default
Date: Tue, 07 Apr 2020 14:33:24 +0000
Message-ID: <84610.c610422509@nixpkgs.nixlore.dev>
In-Reply-To: <84610@nixpkgs.nixlore.dev>
References: <84610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84610#issuecomment-610422509
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been discussed in https://github.com/NixOS/nixpkgs/pull/84008, and should probably still be built, but a separate output of some sort. That way, it'd be outside the runtime closure.
