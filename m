From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathics: Fix unit tests
Date: Wed, 09 Sep 2015 14:59:08 +0000
Message-ID: <9712.c138938289@nixpkgs.nixlore.dev>
In-Reply-To: <9712@nixpkgs.nixlore.dev>
References: <9712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9712#issuecomment-138938289
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where are the broken builds?

It seems to me that there is a dependency of mathics that already prevents building with python 3, so adding explicit disabling in mathics will not change anything regarding Hydra (right now).

If mathics itself is incompatible with py3, it is of course cleaner to explicitly disable.
