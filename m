From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.twisted: disable for python2
Date: Wed, 23 Oct 2019 06:22:11 +0000
Message-ID: <71741.c545287589@nixpkgs.nixlore.dev>
In-Reply-To: <71741@nixpkgs.nixlore.dev>
References: <71741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71741#issuecomment-545287589
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is not enough reason to disable it. Namespace packages function when using `python.buildEnv` with `ignoreCollisions = true`.
