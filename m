From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: update tensorflow for 1.14
Date: Mon, 02 Sep 2019 16:12:17 +0000
Message-ID: <67952.c527196170@nixpkgs.nixlore.dev>
In-Reply-To: <67952@nixpkgs.nixlore.dev>
References: <67952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67952#issuecomment-527196170
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti It looks like the tensorflow libraries don't build with the latest `proto-lens-protoc`.  yorickvP has apparently fixed them up and sent a PR upstream:

https://github.com/tensorflow/haskell/pull/247

I have confirmed that all the packages from this PR build correctly, but I imagine it might just be easier for us to wait until upstream merges in the above PR and makes a new release.  When that happens we will be able to get rid of the stuff from this PR.
