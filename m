From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow 1.1 -> 1.3
Date: Tue, 12 Sep 2017 07:56:23 +0000
Message-ID: <29229.c328772400@nixpkgs.nixlore.dev>
In-Reply-To: <29229@nixpkgs.nixlore.dev>
References: <29229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29229#issuecomment-328772400
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akamus: This is correct: this PR removes tensorboard. However, unfortunately, the dependencies of tensorboard do not build at the moment (see the commit). So the PR is not a regression.
