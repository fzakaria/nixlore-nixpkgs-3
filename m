From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coq_HEAD: Update to the latest commit
Date: Sat, 14 Jan 2017 17:52:28 +0000
Message-ID: <21822.c272640456@nixpkgs.nixlore.dev>
In-Reply-To: <21822@nixpkgs.nixlore.dev>
References: <21822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21822#issuecomment-272640456
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let me rephrase: the version number should start by a digit; this is why I suggest to put a timestamp in front of the output of `git-describe`. Otherwise, this changes the name of the package to something rather confusing.
