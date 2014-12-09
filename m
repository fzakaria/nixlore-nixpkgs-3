From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changelog for 14.12 release
Date: Tue, 09 Dec 2014 18:51:36 +0000
Message-ID: <5263.c66335476@nixpkgs.nixlore.dev>
In-Reply-To: <5263@nixpkgs.nixlore.dev>
References: <5263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5263#issuecomment-66335476
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we also have a section with interesting non-breaking changes?
- git now listens to `$SSL_CERT_FILE` so nixpkgs users don't have to set `$GIT_SSL_CAINFO`
- installer now supports zfs, provides bash completion, and allows you to shell on stage2 load failure
- Important packages: KDE is 3.15, Haskell is ..., NodeJS, Ruby, Python, Perl, databases, ...?
- List of new modules? Can be distilled from https://github.com/NixOS/nixpkgs/compare/release-14.04...release-14.12#diff-201
