From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv fails when merging a directory with a broken symlink
Date: Mon, 16 Aug 2021 16:21:08 +0000
Message-ID: <82685.c899641868@nixpkgs.nixlore.dev>
In-Reply-To: <82685@nixpkgs.nixlore.dev>
References: <82685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82685#issuecomment-899641868
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now believe this behavior is to be expected. See the reasons that convinced me: https://github.com/NixOS/nixpkgs/pull/134215#issuecomment-899481865
On the bright side, when this PR gets merged, the error messages will become less confusing.
