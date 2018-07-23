From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optional static libraries for krb5 and openssl
Date: Mon, 23 Jul 2018 00:37:57 +0000
Message-ID: <43870.r139308394@nixpkgs.nixlore.dev>
In-Reply-To: <43870@nixpkgs.nixlore.dev>
References: <43870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43870#pullrequestreview-139308394
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good!

I think the next step after all of this is to make a static overlay with all of the different flags enabled. We can maybe get this to build a few things on hydra.

Reviewed-by: matthewbauer <matthewbauer@users.noreply.github.com>
