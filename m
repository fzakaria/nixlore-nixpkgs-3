From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Thu, 19 Dec 2019 10:55:39 +0000
Message-ID: <75721.r334554199@nixpkgs.nixlore.dev>
In-Reply-To: <75721@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#pullrequestreview-334554199
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It looks all good to me.
All the tests (except networkd.virtual) are passing and the error reporting, if I force a failure, is working as expected.
Some tests could be rewritter more concisely but I too agree with @kampka that's better to keep things explicit and use fewer abstractions in tests.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
