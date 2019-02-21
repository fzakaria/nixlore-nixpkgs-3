From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prometheus: support v2
Date: Thu, 21 Feb 2019 11:53:47 +0000
Message-ID: <56037.c465972297@nixpkgs.nixlore.dev>
In-Reply-To: <56037@nixpkgs.nixlore.dev>
References: <56037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56037#issuecomment-465972297
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>>>> "Pascal" == Pascal Bach <notifications@github.com> writes:

    Pascal> @azazel75 Sorry, I don't understand what you want to say with
    Pascal> that. Would having two modules `prometheus` and `prometheus2` be an
    Pascal> acceptable way?

Hi Pascal, I'm sorry for my choice of words. Yes I think that having the
two configuration modules running in parallel and independently in at
least 19.03 (or another distribution release) would be the best.

I'm currently spending some time on the patch and I'm rebasing it to
current master, just in the case someone it's still interested on it.
