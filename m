From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xorg: allow overriding via overrideScope'
Date: Fri, 19 Oct 2018 02:19:51 +0000
Message-ID: <45328.c431223659@nixpkgs.nixlore.dev>
In-Reply-To: <45328@nixpkgs.nixlore.dev>
References: <45328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45328#issuecomment-431223659
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this (`master`, really) be merged over into staging? Otherwise various X updates (gathered in #48549) will make it a pain when wanting to merge staging back over.  It will probably be a pain to rebase that on top of this but not too bad and better to do that in a PR, under review, than down the line by some poor soul trying to merge and hoping they don't break everything :P  (and hopefully the updates can be auto-generated to fit this anyway :)).
