From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZFS 0.7.7 leads to disappearing files
Date: Tue, 10 Apr 2018 03:34:46 +0000
Message-ID: <38666.c379963439@nixpkgs.nixlore.dev>
In-Reply-To: <38666@nixpkgs.nixlore.dev>
References: <38666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38666#issuecomment-379963439
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think is makes sense to just revert it in 18.03 and just wait on nixpkgs-unstable until a fix is released.

Any objections? Relevant commit is 8c3cb029e0f4b771676d1e291f1316353ec9a0eb
