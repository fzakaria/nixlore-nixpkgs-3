From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix/ngspice update
Date: Thu, 02 Feb 2017 17:51:54 +0000
Message-ID: <22355.c277031052@nixpkgs.nixlore.dev>
In-Reply-To: <22355@nixpkgs.nixlore.dev>
References: <22355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22355#issuecomment-277031052
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rongcuid: Yes, merging the branch in this PR directly to master would cause lots of conflicts, since it is based on the release branch. Hence I just cherry-picked the single commit on top of master.

Next time you want to make a PR, base your changes on master instead of the release branch. You don't have to move your whole (NixOS) system over, you can build separate packages just fine from a nixpkgs working tree.
