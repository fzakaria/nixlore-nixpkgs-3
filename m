From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tamarin-prover: Fix compile issues
Date: Mon, 07 May 2018 16:31:06 +0000
Message-ID: <40113.c387122882@nixpkgs.nixlore.dev>
In-Reply-To: <40113@nixpkgs.nixlore.dev>
References: <40113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40113#issuecomment-387122882
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice thanks for the explanation! The main reason why I decided to bump the "version" from 1.3.1 to the current development state was because there was never an actual 1.3 in the master branch - so we were effectively always on the development branch. Should have probably been more careful, sorry about that.
We should probably clear the dependencies up to get rid of the dirty fix - as you suggested. If I have time in the near future, I'll see if I can get to it.
