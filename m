From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow 1.1 -> 1.3
Date: Thu, 14 Sep 2017 07:54:47 +0000
Message-ID: <29229.c329403822@nixpkgs.nixlore.dev>
In-Reply-To: <29229@nixpkgs.nixlore.dev>
References: <29229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29229#issuecomment-329403822
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well the terrible html5lib versioning scheme does not help with typos and misunderstandings of all kind. But the crux of the matter seems to be that tensorboard people are reluctant to upgrade to bleach 2.0.

https://github.com/tensorflow/tensorboard/issues/427

And I'm not to thrilled at the idea of packaging essentially unmaintained packages.

So, to re-interate, because tensorboard is not an essential component of ten, I am dropping it until they eventually move to upgrade. (Also they claim that they don't even support python 3.6; see above issue).
