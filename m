From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-utils: don't clobber words with sed eg passed
Date: Mon, 14 Mar 2016 10:03:06 +0000
Message-ID: <13908.c196234224@nixpkgs.nixlore.dev>
In-Reply-To: <13908@nixpkgs.nixlore.dev>
References: <13908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13908#issuecomment-196234224
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sed occurrences weren't replaced with this PR. Still thanks. I pushed a larger refactoring of the code that seems to do less clobbering, although I didn't see how to easily distinguish e.g. `file` words...
