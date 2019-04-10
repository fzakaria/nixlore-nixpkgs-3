From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libow: init at 3.2p1
Date: Wed, 10 Apr 2019 15:59:26 +0000
Message-ID: <59077.r225067499@nixpkgs.nixlore.dev>
In-Reply-To: <59077@nixpkgs.nixlore.dev>
References: <59077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59077#pullrequestreview-225067499
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@divi255 Thank you for your contribution! I'm sorry to hold this up just a tiny bit, but I noticed that at the top of the sourceforge page, there's a note: "Project moved to https://github.com/owfs/owfs/"

SourceForge as a distribution source for this package thus appears to be deprecated. Using the new source would allow us to also utilize the `fetchFromGitHub` helper function to grab the newest release (v3.2p3) that is made available on GitHub as well.
