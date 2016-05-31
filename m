From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Tue, 31 May 2016 13:35:42 +0000
Message-ID: <15562.c222689925@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-222689925
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also looks good to me. Thank you very much! :beers: 

One thing: We've added support for acme to the nginx module which we will finally PR later today. I think the nginx service ordering hack shouldn't be in the acme module but rather dependent services like nginx should order themselves if they depend on it. We can merge it in the current state, though, and later remove it with the nginx PR.
