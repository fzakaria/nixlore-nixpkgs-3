From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bfd, opcodes: Init separate derivations for binutils libraries
Date: Tue, 14 Nov 2017 17:10:33 +0000
Message-ID: <30484.c344328977@nixpkgs.nixlore.dev>
In-Reply-To: <30484@nixpkgs.nixlore.dev>
References: <30484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30484#issuecomment-344328977
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just added a commit to make myself a binutils maintainer too, since we'll eventually want binutils to use the libbfd and libopcodes derivations, which will require coordination with upstream just like merging the patch the build those separately in the first place.

That doesn't change any hashes, so my old build still stands (I though the nixborg build would be a noop but staging changed in the interum). Merging, then.
