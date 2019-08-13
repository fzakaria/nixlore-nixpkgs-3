From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mirrors: Add centos mirror
Date: Tue, 13 Aug 2019 14:37:35 +0000
Message-ID: <66537.c520862461@nixpkgs.nixlore.dev>
In-Reply-To: <66537@nixpkgs.nixlore.dev>
References: <66537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66537#issuecomment-520862461
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this is a misuse of the mirrors feature because you don't actually provide any mirrors. The same effect can be achieved if you just put those urls in list into the `urls` parameter to the `fetchurl`.

Oh. Will try this instead! Not sure though if this will also work for: `urlPrefix`
