From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New package: safe-rm-0.11
Date: Tue, 21 Oct 2014 11:40:11 +0000
Message-ID: <4607.c59914765@nixpkgs.nixlore.dev>
In-Reply-To: <4607@nixpkgs.nixlore.dev>
References: <4607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4607#issuecomment-59914765
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR!

Could you use a tag instead of a rev in the fetchgit? You can do this with `rev = "refs/tags/TAGNAME";`
