From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.tensorflow: 1.15.0 -> 2.0.0
Date: Wed, 08 Jul 2020 05:06:54 +0000
Message-ID: <70910.c655287460@nixpkgs.nixlore.dev>
In-Reply-To: <70910@nixpkgs.nixlore.dev>
References: <70910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70910#issuecomment-655287460
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can someone explain the differences and equivalences?

In TF1, I used `tensorflowWithCuda` and `tensorflowWithoutCuda`.

Now with TF2, what is the equivalent here?

I see:

* `tensorflow_2`
* `tensorflow-bin_2`
* `tensorflow-build_2`

What translates to the "CUDA" and non-CUDA variant?

Also:

> Python 3.8 support requires TensorFlow 2.2 or later.

I see that 2.2 is not yet in nixpkgs.
