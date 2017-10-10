From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoinarmory: build correctly from source, using *our* libs
Date: Tue, 10 Oct 2017 04:10:23 +0000
Message-ID: <29977.c335355673@nixpkgs.nixlore.dev>
In-Reply-To: <29977@nixpkgs.nixlore.dev>
References: <29977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29977#issuecomment-335355673
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More bad news: my build using this patch has issues syncing with bitcoind and checking new blocks, making it pretty much unusable for anything outside of offline transactions, probably. I think it's best we shelve this for now.  I'll revisit this if I see a lot of upstream activity. Thanks again.
