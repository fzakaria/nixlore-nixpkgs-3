From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] WIP: initial packages for LXQt 0.9.0, a light-weight desktop
Date: Wed, 20 May 2015 13:47:22 +0000
Message-ID: <7890.c103894085@nixpkgs.nixlore.dev>
In-Reply-To: <7890@nixpkgs.nixlore.dev>
References: <7890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7890#issuecomment-103894085
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iyzsong Since you're asking, I guess you're saying that release tarballs are usually better?  Why's that?
I used the git repositories for the following reasons (most important to least):
1. The lxqt developers have a "meta" repository that shows how to build all the projects; so it's easiest to use that as an up-to-date reference.
2. Not all of the packages they recommend are in the release directory anyway.
3. Release tarballs are more likely to disappear.
