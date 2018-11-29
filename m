From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: seafile-shared-6.2.4 fails to build: http-tx-mgr.c:1115:5: error: duplicate case value
Date: Thu, 29 Nov 2018 23:08:32 +0000
Message-ID: <51238.c443028077@nixpkgs.nixlore.dev>
In-Reply-To: <51238@nixpkgs.nixlore.dev>
References: <51238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51238#issuecomment-443028077
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch What was the result of you backporting?

Btw, `git bisect` suggests that this build failure was introduced by 5d07a3270e6998256d03c0171bf742b834d4af14.
