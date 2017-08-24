From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: default of IsolateClientAddr in SocksPort was inverted
Date: Thu, 24 Aug 2017 09:50:49 +0000
Message-ID: <28522.c324588998@nixpkgs.nixlore.dev>
In-Reply-To: <28522@nixpkgs.nixlore.dev>
References: <28522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28522#issuecomment-324588998
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree the old version is incorrect (perhaps the defaults used to be different?) I'm weakly in favour of removing the "fast" variant, but I think it makes sense to merge this in the interim anyway.
EDIT: I was too hasty, I think the above is incorrect.
