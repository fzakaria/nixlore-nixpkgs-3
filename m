From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.tensorflow-tensorboard: 1.7.0 -> 1.9.0
Date: Wed, 04 Jul 2018 07:02:18 +0000
Message-ID: <42783.c402383431@nixpkgs.nixlore.dev>
In-Reply-To: <42783@nixpkgs.nixlore.dev>
References: <42783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42783#issuecomment-402383431
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda Note that the tensorflow build for most recent python does not check dependencies, precisely because of the bleach issue. So this may explain why "python3 is fine".

Presumably though, you will need to upgrade the version of tensorflow at the same time as tensorboard to keep it happy. I see that the current version is 1.9.0-rc2 --- why not wait until 1.9.0 is out and try then with consistent versions?
