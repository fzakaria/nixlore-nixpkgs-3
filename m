From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin: stdenv-bootstrap-tools and cc-wrapper test failures
Date: Mon, 07 Jan 2019 04:19:02 +0000
Message-ID: <53496.c451817669@nixpkgs.nixlore.dev>
In-Reply-To: <53496@nixpkgs.nixlore.dev>
References: <53496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53496#issuecomment-451817669
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lnl7 How can i test that changes to bootstrap tools actually work? I think we should be able to just remove dsymutil from the bootstrapping as it is only needed for debug symbols. I'm not sure how to confirm that though. Relevant PR is #53539.
