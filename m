From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Ledger 3: Update to latest git & fixes
Date: Wed, 04 Sep 2013 11:13:15 +0000
Message-ID: <911.c23781664@nixpkgs.nixlore.dev>
In-Reply-To: <911@nixpkgs.nixlore.dev>
References: <911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/911#issuecomment-23781664
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah OK, its tests that are failing on Darwin. Disabling tests conditionally
for Darwin should be the best solution if it otherwise builds fine.
On Sep 4, 2013 12:55 PM, "Moritz Ulrich" moritz@tarn-vedra.de wrote:

> Linux should work fine, but I couldn't test on Darwin yet. Will check this
> tonight, if that's OK. If It's too disturbing please revert and I'll submit
> a new PR.
> On Sep 4, 2013 12:49 PM, "Peter Simons" notifications@github.com wrote:
> 
> > This update causes plenty of test failures on Darwin:
> > http://hydra.nixos.org/build/5958350/nixlog/2/raw. The Linux build is
> > still in the queue ...
> > 
> > —
> > Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/911#issuecomment-23780589
> > .
