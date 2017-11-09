From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php: add config.php.mysqlnd option
Date: Thu, 09 Nov 2017 10:01:38 +0000
Message-ID: <31170.r75380307@nixpkgs.nixlore.dev>
In-Reply-To: <31170@nixpkgs.nixlore.dev>
References: <31170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31170#pullrequestreview-75380307
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Can you clarify what you mean by 'I was not able to achieve what you are trying to do here with it'?

I've read the definition of `composableDerivation` and tried to move `mysqlnd` into `cfg`. In the end this failed because I could not read `cfg` from flags and I could not affect one flag from another.

Reviewed-by: orivej <orivej@users.noreply.github.com>
