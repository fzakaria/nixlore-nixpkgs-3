From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] souper: 2017-01-05 -> 2017-03-07
Date: Sat, 18 Mar 2017 18:49:09 +0000
Message-ID: <22971.c287566479@nixpkgs.nixlore.dev>
In-Reply-To: <22971@nixpkgs.nixlore.dev>
References: <22971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22971#issuecomment-287566479
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `rsas/klee` branch is preferred for reasons discussed here:

https://github.com/google/souper/blob/66c52cfb30fa91db90bebf0738fd3b5a55d37305/README#L107

While that text has been there for a while, they recently changed their build script to default to grabbing this version as well:

https://github.com/google/souper/blob/ec1f999b5ce28d556d2a813516eb83b1be0c4967/update_deps.sh#L19

So using the `rsas/klee` fork (and the specified branch) seemed like the thing to do.

Sound good?
