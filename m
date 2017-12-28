From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python: can not use imperatively installed packages as libraries
Date: Thu, 28 Dec 2017 12:14:53 +0000
Message-ID: <10597.c354279461@nixpkgs.nixlore.dev>
In-Reply-To: <10597@nixpkgs.nixlore.dev>
References: <10597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10597#issuecomment-354279461
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option 3: Only look in ```$NIX_PROFILES``` if ```$PYTHON_USE_NIX_PROFILES``` (or something) is set.  The default could be off, but it'd be trivial for users to turn it on (no rebuild needed).
