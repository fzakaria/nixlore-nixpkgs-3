From: "kevinmarsh" <kevinmarsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add pyScss python package
Date: Thu, 26 Mar 2015 14:30:25 +0000
Message-ID: <6993.c86541264@nixpkgs.nixlore.dev>
In-Reply-To: <6993@nixpkgs.nixlore.dev>
References: <6993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6993#issuecomment-86541264
X-GitHub-Login: kevinmarsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm looks like the [the build failed](https://travis-ci.org/NixOS/nixpkgs/builds/55944022) due to changing `enum34` trigging `beets` to be built which ultimately fails due to a problem stemming from compiling `kyotocabinet`, I think I'l split the change to `enum34` into a separate PR for further investigation.
