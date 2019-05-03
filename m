From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixman: 0.38.0 -> 0.38.4
Date: Fri, 03 May 2019 19:01:00 +0000
Message-ID: <60695.c489204951@nixpkgs.nixlore.dev>
In-Reply-To: <60695@nixpkgs.nixlore.dev>
References: <60695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60695#issuecomment-489204951
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes are very minor, perhaps we should skip this (or wait until we're rebuilding anyway)?


Complete list of changes:

              Post-release version bump to 0.38.3
              Makefile.am: Update download links
              Makefile.am: Ship Meson assembly test files in the tarball
              Pre-release version bump to 0.38.4


Since we don't use meson for pixman, and I doubt we are interested in download links in a makefile, this seems not particularly useful for us :).
