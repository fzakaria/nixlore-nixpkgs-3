From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jenkins: 2.93 -> 2.94
Date: Wed, 14 Feb 2018 21:35:58 +0000
Message-ID: <32601.c365752774@nixpkgs.nixlore.dev>
In-Reply-To: <32601@nixpkgs.nixlore.dev>
References: <32601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32601#issuecomment-365752774
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> *every* git version could be built from source by simply passing an optional parameter to the package

As a start, I think this should be doable via a combination of #30588 and a package override.
