From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolisp, ccl and sbcl improvements
Date: Wed, 30 Sep 2015 21:59:01 +0000
Message-ID: <10104.c144554060@nixpkgs.nixlore.dev>
In-Reply-To: <10104@nixpkgs.nixlore.dev>
References: <10104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10104#issuecomment-144554060
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor i have fixed that, it should work now, hopefully.  somehow the assertion works differently then i thought so i put it back to avoid evaluating ccl on darwin, which is not supported.  thank you!
