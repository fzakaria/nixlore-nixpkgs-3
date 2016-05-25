From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Agda: 2.4.2.3 -> 2.5.1
Date: Wed, 25 May 2016 13:46:51 +0000
Message-ID: <15595.c221581050@nixpkgs.nixlore.dev>
In-Reply-To: <15595@nixpkgs.nixlore.dev>
References: <15595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15595#issuecomment-221581050
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laMudri I reverted the merge itself. Please open a new PR if you want these changes integrated. Feel free to use the version I posted, but beware that it is untested, so please confirm that it is still valid.

I think the only problem was writing to the auto-generated file, so if you address that we can go ahead with your changes. The original issue is quite old at this point (17 days as of this writing) with no alternative solution.
