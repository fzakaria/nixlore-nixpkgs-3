From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tcl/tk: update to 8.5.15, fix #1479
Date: Sat, 25 Jan 2014 18:03:58 +0000
Message-ID: <1515.c33295313@nixpkgs.nixlore.dev>
In-Reply-To: <1515@nixpkgs.nixlore.dev>
References: <1515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1515#issuecomment-33295313
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you mentioned @iyzsong, this will trigger a lot of rebuilds (3368). I'm building them now to test, but I guess it should go into its own feature branch. Does puredata 0.45-4 work with the current versions of tk/tcl in nixpkgs? Alternatively, we could add the newer version of tk and tcl but not change the default versions.
