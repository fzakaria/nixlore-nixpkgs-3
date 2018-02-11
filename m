From: "va1entin" <va1entin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynacl: ignore timeout in tests
Date: Sun, 11 Feb 2018 20:39:24 +0000
Message-ID: <34858.c364786301@nixpkgs.nixlore.dev>
In-Reply-To: <34858@nixpkgs.nixlore.dev>
References: <34858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34858#issuecomment-364786301
X-GitHub-Login: va1entin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The timeout was not fixed there, the deadline was but due to my inexperience (my first "big" PR to nixpkgs) I thought preCheck was the right stage to go with, @dotlambda was right of course: I want prePatch.

Thanks for your patience and help, guys! Creating a patch file now :blush:
