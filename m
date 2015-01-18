From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] monad-control: 0.3.3.0 -> 1.0.0.1 + reverse dependency upgrades
Date: Sun, 18 Jan 2015 12:11:51 +0000
Message-ID: <5790.c70405835@nixpkgs.nixlore.dev>
In-Reply-To: <5790@nixpkgs.nixlore.dev>
References: <5790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5790#issuecomment-70405835
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The staging branch is for changes that have been tested, verified, and that are known to work. We use the branch only to batch changes that trigger massive re-builds.

I'm not sure what to do about this PR. My gut felling is that it's going to affect many other packages, but I don't know for sure and I don't have the time to test it either because I'm working on the `haskellngPackages` set instead. I'd rather defer to someone else to make the decision whether to merge or not.
