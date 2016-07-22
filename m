From: "amiloradovsky" <amiloradovsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] new package: evilwm-1.1.1
Date: Fri, 22 Jul 2016 10:39:59 +0000
Message-ID: <17104.c234512561@nixpkgs.nixlore.dev>
In-Reply-To: <17104@nixpkgs.nixlore.dev>
References: <17104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17104#issuecomment-234512561
X-GitHub-Login: amiloradovsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect, it was introduced as a portability layer.
For example, if I remember correctly, the initial (`sed -i`) version passed on only one "linux" platform (CI), while `substituteInPlace`-version -- on both of them. Don't know why.
