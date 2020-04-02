From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Per RFC45, remove all unquoted URLs
Date: Thu, 02 Apr 2020 05:41:14 +0000
Message-ID: <83909.c607632683@nixpkgs.nixlore.dev>
In-Reply-To: <83909@nixpkgs.nixlore.dev>
References: <83909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83909#issuecomment-607632683
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got in touch with infinisil on IRC and was able to compare his automatic tool against my hand cranked madness, and they mostly agree. His tool caught more URLs than mine, so I've added those.  We had a few merge conflicts between the two approaches due to white space handling, those are resolved.

However, his tool did expose a bug in a particular package.  So far I have left that string alone for the time being, and I'll let someone submit a PR to fix the bug instead.

Other than those errata, both approaches are in agreement.
