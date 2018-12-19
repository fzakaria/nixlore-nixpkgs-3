From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaom: create shared libraries, fix version reported in aom.pc
Date: Wed, 19 Dec 2018 07:57:14 +0000
Message-ID: <52443.c448502556@nixpkgs.nixlore.dev>
In-Reply-To: <52443@nixpkgs.nixlore.dev>
References: <52443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52443#issuecomment-448502556
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also thought about having a `fake-git` that ignores `git-pull`, fails on `git-clone` and generates the right output for some git commands such as `git-describe` according to environment variables i.e. `FAKE_GIT_VERSION`. I think it is worth to have such a wrapper, I just didn't wanted to procrastinate in that direction back then.
