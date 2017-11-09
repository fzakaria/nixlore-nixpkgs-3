From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postage: replaced by pgmanage-10.0.2
Date: Thu, 09 Nov 2017 05:55:23 +0000
Message-ID: <31241.r75334433@nixpkgs.nixlore.dev>
In-Reply-To: <31241@nixpkgs.nixlore.dev>
References: <31241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31241#pullrequestreview-75334433
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is reasonable to break compatibility here if we really want to backport the name change. The change could have implications we can't possibly anticipate so the user should be informed. The only way we can do that after a release is by aborting the evaluation with i.e. an assertion. :unamused: 

To the question if we want to backport this at all: @basvandijk Are you expecting that we won't be able to easily backport patches due to the name change?
