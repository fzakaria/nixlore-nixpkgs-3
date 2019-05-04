From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tup: Let tup passthrough NIX_* env vars
Date: Sat, 04 May 2019 12:55:27 +0000
Message-ID: <60016.c489324527@nixpkgs.nixlore.dev>
In-Reply-To: <60016@nixpkgs.nixlore.dev>
References: <60016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60016#issuecomment-489324527
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xzfc i see that my patch is really not enough (e.g. in cases with `NIX_HARDENING_ENABLE` etc.)

I am closing this PR and wil try to get something working that follows your idea with the `NIX_TUP_ENV` var. Thank you very much for your input!
