From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.flannel: port to python, unbreak
Date: Wed, 15 Apr 2020 18:02:33 +0000
Message-ID: <85252.c614191621@nixpkgs.nixlore.dev>
In-Reply-To: <85252@nixpkgs.nixlore.dev>
References: <85252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85252#issuecomment-614191621
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into it. I'd still love if we could somehow test vxlan (to ensure more production-grade deployments work), but I agree having a flannel test with another backend is preferrable over a totally broken one.
