From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: add missing libs and clean up
Date: Sat, 24 Jan 2015 15:19:31 +0000
Message-ID: <5907.c71321839@nixpkgs.nixlore.dev>
In-Reply-To: <5907@nixpkgs.nixlore.dev>
References: <5907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5907#issuecomment-71321839
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis did manage to do a complete build without error (https://travis-ci.org/NixOS/nixpkgs/builds/48163562#L3480), before it had a seemingly unrelated problem evaluating `python2.7-pync-1.4` during the building of a `nixpkgs-tarball` (which looks like it may be a result of the recent changes to Ruby).
