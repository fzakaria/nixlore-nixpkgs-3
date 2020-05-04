From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: replace bazaar with breezy
Date: Mon, 04 May 2020 07:58:54 +0000
Message-ID: <85539.r404774755@nixpkgs.nixlore.dev>
In-Reply-To: <85539@nixpkgs.nixlore.dev>
References: <85539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85539#pullrequestreview-404774755
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I approve of this PR, less python2-only packages is a plus.
csv2svn only uses bazaar as `checkInput` not much to stop working here as long as the tests succeed.
It would probably a good idea to add the deprecation notice into the release-notes and maybe even add some documentation to the manual, however i would not even know where to put it

Reviewed-by: makefu <makefu@users.noreply.github.com>
