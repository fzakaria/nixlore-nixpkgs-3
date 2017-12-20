From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundler: 1.14.6 -> 1.16.1
Date: Wed, 20 Dec 2017 00:43:26 +0000
Message-ID: <30881.c352930730@nixpkgs.nixlore.dev>
In-Reply-To: <30881@nixpkgs.nixlore.dev>
References: <30881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30881#issuecomment-352930730
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this to latest nixpkgs-unstable.

The gitlab service module still seems to be broken on current nixpkgs-unstable - at least the corresponding VM test fails, and I'm unable to get a new gitlab set up via the nixos module either.

So I don't really see how merging this breaks gitlab more than it currently already is.

@globin, @fpletz: Could you please elaborate?
