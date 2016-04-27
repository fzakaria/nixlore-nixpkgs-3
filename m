From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple outputs for openssl
Date: Wed, 27 Apr 2016 17:02:44 +0000
Message-ID: <15011.c215149124@nixpkgs.nixlore.dev>
In-Reply-To: <15011@nixpkgs.nixlore.dev>
References: <15011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15011#issuecomment-215149124
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst if `dev` propagates `out`, then adding `dev` to the inputs should also bring in `out`, and both would be added to the builder's environment. At that point, it shouldn't really matter which input brought in what. I think it's better if you describe more fully what it is you're trying to do.
