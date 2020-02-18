From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Tue, 18 Feb 2020 15:45:19 +0000
Message-ID: <80037.c587526710@nixpkgs.nixlore.dev>
In-Reply-To: <80037@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#issuecomment-587526710
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar @Ma27 I've responded to your comments above. Unfortunately, as I've now learned that composer isn't deterministic, unless Snipe IT were to ship a release tarball with the vendor directory, I'm not sure how to go about packaging this.

> Can you make sure to file some bug reports upstream for the patching you've done? They might have some better tips, or be able to make some improvements to make our task here easier.

@grahamc I'll do this once this PR is landed and I know if there are any more changes that would be helpful.
