From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow 1.1 -> 1.3
Date: Sat, 16 Sep 2017 02:06:30 +0000
Message-ID: <29229.c329938155@nixpkgs.nixlore.dev>
In-Reply-To: <29229@nixpkgs.nixlore.dev>
References: <29229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29229#issuecomment-329938155
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW I have a working build with TensorBoard (which I made separately) but it doesn't support Python 3.6, so I guess your approach is better. 

6abb29f460303427d693cb435b2c686477a0865d has been merged recently which messes with your patch; you probably can just revert it and leave only 2.7 and 3.6.
