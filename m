From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "TOS hash mismatch" when using acme / simp_le / letsencrypt
Date: Tue, 02 Aug 2016 19:35:03 +0000
Message-ID: <17455.c237017812@nixpkgs.nixlore.dev>
In-Reply-To: <17455@nixpkgs.nixlore.dev>
References: <17455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17455#issuecomment-237017812
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz Awesome; thanks for the very fast fix!

I'm wondering if there's a more permanent way to solve this - being unable to deploy new servers whenever letsencrypt releases a new TOS seems a bit fragile.  Maybe we could add a configuration option to set the TOS hash on the command line when invoking simp_le?
