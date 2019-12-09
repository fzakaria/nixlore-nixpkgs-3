From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option request: services.baloo.enable
Date: Mon, 09 Dec 2019 02:31:35 +0000
Message-ID: <63489.c563036379@nixpkgs.nixlore.dev>
In-Reply-To: <63489@nixpkgs.nixlore.dev>
References: <63489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63489#issuecomment-563036379
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably doesn't help you very much, but I'd like to point out that baloo has gotten a lot better than it was in the past and the only cases where where it has run wild recently has been because it just did what it was supposed to - index files.

You probably want to exclude network file systems and remote FUSE systems (I had a particularly bad experience with MP3FUSE) but as long as it just does local files, it absolutely flies.
