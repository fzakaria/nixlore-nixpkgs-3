From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkRemovedOptionModule: add replacement argument
Date: Thu, 31 Mar 2016 09:48:59 +0000
Message-ID: <14311.c203856626@nixpkgs.nixlore.dev>
In-Reply-To: <14311@nixpkgs.nixlore.dev>
References: <14311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14311#issuecomment-203856626
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Installation instructions for GnuPG are off-topic for the Nixpkgs git repository.

Ah, I understand.

> As it is, it's impossible to cherry-pick the NixOS extension to release-16.03 without cherry-picking the deprecation of the agent option, too.

I’m not sure how I should split them then, because I’d have to modify the gpg line in any case; would that lead to a merge conflict on cherry pick?
