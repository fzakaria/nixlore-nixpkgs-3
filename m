From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: fix golang support
Date: Fri, 29 Mar 2019 00:02:31 +0000
Message-ID: <57656.c477814582@nixpkgs.nixlore.dev>
In-Reply-To: <57656@nixpkgs.nixlore.dev>
References: <57656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57656#issuecomment-477814582
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That being said, I don't think we should necessarily switch to latest for release branches, that may make use of a fix for golang. So if you think a backport would be acceptable in release branches, please tell me so, I will then propose separate PRs.
