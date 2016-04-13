From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] Add service module and test for Taskserver
Date: Wed, 13 Apr 2016 12:49:29 +0000
Message-ID: <14476.c209415475@nixpkgs.nixlore.dev>
In-Reply-To: <14476@nixpkgs.nixlore.dev>
References: <14476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14476#issuecomment-209415475
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: This is just for the olink derivation:
`nix-store --check -r  0.01s user 0.00s system 0% cpu 4.037 total`
So it's around +4s build time.
