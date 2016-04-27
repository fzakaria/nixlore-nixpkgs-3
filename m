From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betamax: Disable tests
Date: Wed, 27 Apr 2016 18:32:55 +0000
Message-ID: <15037.c215184314@nixpkgs.nixlore.dev>
In-Reply-To: <15037@nixpkgs.nixlore.dev>
References: <15037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15037#issuecomment-215184314
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I disabled all the tests, as I do not understand how to disable only the `integration` tests, which are the failing ones.

I'm sorry. If someone can come up with a better fix, please go ahead.

---

Either way: Why was unstable released with this update included if the tests fail? I mean, seriousely, this breaks updates!
