From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tensorflow build fails on master
Date: Wed, 03 Jan 2018 19:38:17 +0000
Message-ID: <31492.c355105976@nixpkgs.nixlore.dev>
In-Reply-To: <31492@nixpkgs.nixlore.dev>
References: <31492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31492#issuecomment-355105976
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I did not manage to rebase the branch in question onto master. (The patch of bazel does not apply any more, and the simplest fix yields a version which can't build tensorflow.) It seems that in the absence of @abbradar we'll have to return to the wheel-based build.
