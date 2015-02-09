From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kill libiconvOr*
Date: Mon, 09 Feb 2015 14:44:04 +0000
Message-ID: <6166.c73519368@nixpkgs.nixlore.dev>
In-Reply-To: <6166@nixpkgs.nixlore.dev>
References: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166#issuecomment-73519368
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy, the consensus -- as I remember it -- is that patches should be tested (i.e. in their own build jobs), and only _after_ those tests have succeeded, they should go to `staging`. The purpose of `staging`is not to test the patches, it's only purpose is to batch multiple mass-rebuilding changes, i.e. `staging` should always be in a state where it can be merged immediately, if we want to. This is a very reasonable policy, IMHO, and I don't understand why seem to be opposed to it.
