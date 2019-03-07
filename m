From: "cprussin" <cprussin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.conduit-extra broken on master
Date: Thu, 07 Mar 2019 05:29:08 +0000
Message-ID: <47218.c470390562@nixpkgs.nixlore.dev>
In-Reply-To: <47218@nixpkgs.nixlore.dev>
References: <47218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47218#issuecomment-470390562
X-GitHub-Login: cprussin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced this is truly resolved @xeji and @srhb -- this exact failure was reported to me via https://github.com/cprussin/nixjs/issues/3 so I'm thinking this transient builder issue is somehow happening for some cases.  Also from https://github.com/snoyberg/conduit/issues/385 it seems others are starting to get more consistent failures, so I'm thinking nixpkgs might start seeing this issue again when the package needs to be rebuilt.  Would there be any way to disable the test in the package in nixpkgs or something similar?
