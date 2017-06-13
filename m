From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psmisc: 22.21 -> 23.0
Date: Tue, 13 Jun 2017 12:13:54 +0000
Message-ID: <26548.c308096677@nixpkgs.nixlore.dev>
In-Reply-To: <26548@nixpkgs.nixlore.dev>
References: <26548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26548#issuecomment-308096677
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that psmisc has moved from sourceforge to gitlab[1]:

> As of 2015-06-30, this project may now be found at https://gitlab.com/psmisc/psmisc.

However it appears this new release is still on sourceforge and I didn't see a good way to get a release tarball from their gitlab page, so sticking with the sourceforge hosting for now.

Best I saw on gitlab was requesting the release tag as a tarball, which requires generating the autoconf stuff and the tarball may be dynamically generated (not sure).

[1] https://sourceforge.net/projects/psmisc
