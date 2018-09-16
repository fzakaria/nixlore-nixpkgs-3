From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.18.0 -> 2.19.0
Date: Sun, 16 Sep 2018 22:13:59 +0000
Message-ID: <46723.c421842651@nixpkgs.nixlore.dev>
In-Reply-To: <46723@nixpkgs.nixlore.dev>
References: <46723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46723#issuecomment-421842651
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

I too saw the t5562 failure, and with your patchshebang this seems to work for me--and when using musl.

I'd like to re-confirm all the test special-cases for musl but I can't do that right away and can submit any changes in a later PR when I get to it.

Thanks!
