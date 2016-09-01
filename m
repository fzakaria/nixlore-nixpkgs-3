From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildbot9 and plugins
Date: Thu, 01 Sep 2016 06:07:00 +0000
Message-ID: <17699.c243984795@nixpkgs.nixlore.dev>
In-Reply-To: <17699@nixpkgs.nixlore.dev>
References: <17699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17699#issuecomment-243984795
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin its very close and I will have a look again at it this morning. I don't want to scare off @nand0p and @ryansydnor either, a lot of effort has gone in this and I'm glad they are working on this, but quite frankly, with the amount of broken packages in `python-packages.nix` it becomes a real pain to maintain. Now they shouldn't be the victim of that of course but since I noticed some commits in this PR breaking stuff I became a bit more careful with just merging and having stuff fixed afterwards (especially before branching).

Anyway, as I mentioned before, reverting the change to wrapPythonPrograms will have to be discussed separately after we get the rest in.
