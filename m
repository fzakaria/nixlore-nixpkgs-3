From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Minimal: 3.7.4 -> 3.7.5
Date: Thu, 21 Nov 2019 19:56:20 +0000
Message-ID: <73824.c557247063@nixpkgs.nixlore.dev>
In-Reply-To: <73824@nixpkgs.nixlore.dev>
References: <73824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73824#issuecomment-557247063
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh does this somehow make sense to you? Otherwise, I'd suggest to revert back to `(callPackage ./cpython`, as in https://github.com/NixOS/nixpkgs/pull/66762 - maybe while doing a bump to 3.7.5 (and adding a comment on why it's the way it currently is).
