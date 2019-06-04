From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport crashes on start with new Darwin stdenv
Date: Tue, 04 Jun 2019 00:17:03 +0000
Message-ID: <61596.c498471891@nixpkgs.nixlore.dev>
In-Reply-To: <61596@nixpkgs.nixlore.dev>
References: <61596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61596#issuecomment-498471891
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the short term fix is just to use llvm6. At some point, I'll try to dig into what is actually happening, but I suspect something has changed in how llvm handles threads.
