From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow 1.1 -> 1.3
Date: Tue, 12 Sep 2017 20:00:22 +0000
Message-ID: <29229.c328967772@nixpkgs.nixlore.dev>
In-Reply-To: <29229@nixpkgs.nixlore.dev>
References: <29229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29229#issuecomment-328967772
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, tensorboard still won't build, because it depends on exactly htlm5lib 9999999 (that's seven nines), which does not build. If you know @akamaus where to complain to get tensorboard people to put decent dependencies on their lib then let me know.

I'll reiterate my observation that tensorflow works perfectly well without tensorboard. So I maintain that this PR is the way to go until tensorboard uses saner dependencies.
