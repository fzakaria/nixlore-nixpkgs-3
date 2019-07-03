From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [19.03] gnupg: change default keyserver to non-SKS
Date: Wed, 03 Jul 2019 18:54:48 +0000
Message-ID: <63964.c508215827@nixpkgs.nixlore.dev>
In-Reply-To: <63964@nixpkgs.nixlore.dev>
References: <63964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63964#issuecomment-508215827
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wiktor-k In my opinion, if we think of doing `self-sigs-only`, then we might just as well switch to keys.openpgp.org, as self-sigs-only has the same drawbacks as keys.openpgp.org except even stronger (as it doesn't even have said ~2k keys keys.openpgp.org has) -- in exchange it does have the latest up-to-date sks-keyservers dump… hmm… well, adding that one to the poll, as :tada: :)
