From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Thu, 27 Sep 2018 23:11:01 +0000
Message-ID: <47159.c425270776@nixpkgs.nixlore.dev>
In-Reply-To: <47159@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#issuecomment-425270776
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eqyiel It was indeed some bogus state from earlier runs, it works on a fresh qcow filesystem.
I didn't yet run the other tests, but good to see some coverage :-)

Can you cherry-pick the sendmail patch [from my branch](https://github.com/flokli/nixpkgs/commit/f7a66a0d40a3b448890173692d2530a275edbfed)?
