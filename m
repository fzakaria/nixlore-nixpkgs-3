From: "MarcWeber" <MarcWeber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Tue, 23 Apr 2013 20:08:49 +0000
Message-ID: <310.c16883097@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-16883097
X-GitHub-Login: MarcWeber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right that it can be done.  http://mawercer.de/tmp/gimp-git.patch shows that I have "regions" which update name and src at the same time - so that the derivation name always contains svn/git revision. That's harder doing the way you propose. Anyway, I was wrong: This patch is not required by my PHP patches - so maybe I should just create pull requests and see what happens ..
