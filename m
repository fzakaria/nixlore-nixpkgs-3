From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "bazel: fix darwin build on hydra"
Date: Fri, 13 Jul 2018 16:46:42 +0000
Message-ID: <43479.c404889045@nixpkgs.nixlore.dev>
In-Reply-To: <43479@nixpkgs.nixlore.dev>
References: <43479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43479#issuecomment-404889045
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not to stir up an argument here, but this goes both ways; introducing such a big change (a 300% blowup in code size after all) to a package should not be merged lightly, and wait at last a few days to see if the maintainer has any comments (the PR was merged after one day).
Especially in this case, where [an update PR by the maintainer](https://github.com/NixOS/nixpkgs/pull/42735#issuecomment-404817039) was pending at the same time.
