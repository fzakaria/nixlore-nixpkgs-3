From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: ignore timeout in tests
Date: Mon, 12 Feb 2018 00:25:30 +0000
Message-ID: <34858.c364805233@nixpkgs.nixlore.dev>
In-Reply-To: <34858@nixpkgs.nixlore.dev>
References: <34858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34858#issuecomment-364805233
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that tests do not fail anymore on my Banana Pi with this PR applied.
So from my point of view this is ready to go and then we can further investigate how to use system libsodium.
