From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] man-db > man
Date: Thu, 10 Mar 2016 18:12:38 +0000
Message-ID: <13816.c194982783@nixpkgs.nixlore.dev>
In-Reply-To: <13816@nixpkgs.nixlore.dev>
References: <13816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13816#issuecomment-194982783
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, making lots of packages dependent on `less` seems unnecessary when there is a perfectly good runtime configuration mechanism. Also, setting `PAGER` makes things more predictable, since you know what you get (namely `$PAGER`), rather than whatever the built-in default of each program happens to be.
