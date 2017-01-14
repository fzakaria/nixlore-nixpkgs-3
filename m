From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sat, 14 Jan 2017 11:10:31 +0000
Message-ID: <21822.c272617485@nixpkgs.nixlore.dev>
In-Reply-To: <21822@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#issuecomment-272617485
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coq-V8.6beta1` is definitely a wrong name: `coq` is enough, or `coq-head` (or `coq-master` or whatever) if you want to distinguish is from the released ones. For the version you need a number that increases with time (before the hash); the commit date might be more readable than the number of tags.

Finally, what about something like `coq-head-${date}-${git-describe}`?
