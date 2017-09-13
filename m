From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytest (pytest_30 and pytest_32) fail to build on Python 3.5
Date: Wed, 13 Sep 2017 10:39:44 +0000
Message-ID: <29301.c329129062@nixpkgs.nixlore.dev>
In-Reply-To: <29301@nixpkgs.nixlore.dev>
References: <29301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29301#issuecomment-329129062
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to sandboxed building fixes the problem - thanks!

I suppose that still leaves open the question on _why_, but that question doesn't quite interest me enough to keep researching.
