From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beancount: init at 2016-04-08
Date: Sun, 10 Apr 2016 19:12:38 +0000
Message-ID: <14533.c208046243@nixpkgs.nixlore.dev>
In-Reply-To: <14533@nixpkgs.nixlore.dev>
References: <14533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14533#issuecomment-208046243
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer We have some Python build-in modules that need to be added explicitly in the case of CPython 2.x, like sqlite and readline. However, that is not the case with hashlib. Hashlib should work and does indeed work as you showed.

Let's apply the changes I recommended and see how it turns out. If it still doesn't work I'll have a look at it.
