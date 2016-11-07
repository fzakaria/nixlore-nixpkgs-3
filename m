From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: update kernel in release-16.03
Date: Mon, 07 Nov 2016 15:56:25 +0000
Message-ID: <20226.c258874855@nixpkgs.nixlore.dev>
In-Reply-To: <20226@nixpkgs.nixlore.dev>
References: <20226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20226#issuecomment-258874855
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I think there's no real official announcement about EOL, but~~ it's really lots of work to keep up with all those CVEs, and AFAIK contributors generally didn't want to do the work longer than a few weeks after a new stable release.

I picked linux-4.4.30. Just `git cherry-pick -x` suitable patches, and submit PR against release-16.03 (you can repeat once a while). Perhaps ping me, if noone merges it. The Hydra job should not be a problem, if given a lower priority; it's the manpower/motivation that is/was missing.
