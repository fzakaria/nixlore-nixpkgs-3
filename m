From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Tue, 30 Aug 2016 08:31:05 +0000
Message-ID: <17699.c243370105@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-243370105
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to push some of these commits (basically all the separate packages) to make this PR a bit smaller and more manageable. Especially the latest change regarding the wrapper will need to be considered separately. I suggest we push buildbot first, and then fix the wrapper related issue, either by another fix, or undoing the wrapper change.
