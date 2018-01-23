From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] innoextract: support extraction of multi-file archives
Date: Tue, 23 Jan 2018 01:53:18 +0000
Message-ID: <33999.c359643652@nixpkgs.nixlore.dev>
In-Reply-To: <33999@nixpkgs.nixlore.dev>
References: <33999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33999#issuecomment-359643652
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My line of reasoning was that considering this is more likely to be used on desktop systems where the parts of the closure is probably available, it is better than adding non-free.

The other option is of course to simply toggle it to false by default and use overrides for those that don't mind the large closure.
