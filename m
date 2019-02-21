From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python: qiskit: 0.6.1 -> 0.7.3
Date: Thu, 21 Feb 2019 09:10:03 +0000
Message-ID: <56078.c465920202@nixpkgs.nixlore.dev>
In-Reply-To: <56078@nixpkgs.nixlore.dev>
References: <56078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56078#issuecomment-465920202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that `python-unstable` doesn't have `scikit-build`

Now it has. However, we have too many build failures over there. Hence, let's not care about the qiskit bump which is already there and target master. I'm sorry :/

> I'm trying to figure out what's wrong.

During the build of which package are you getting the error? You can use `pytest_3` if that helps. However, that's not yet available on master which is an argument in favor of targeting python-unstable. Maybe, we'll just have to wait until https://github.com/NixOS/nixpkgs/pull/55757 is merged.
