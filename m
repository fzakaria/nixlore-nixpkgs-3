From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit needs a 'deepClone' parameter
Date: Tue, 17 Feb 2015 16:58:03 +0000
Message-ID: <6395.c74703788@nixpkgs.nixlore.dev>
In-Reply-To: <6395@nixpkgs.nixlore.dev>
References: <6395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6395#issuecomment-74703788
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you are right. I wrote https://github.com/NixOS/nixpkgs/pull/5252, but later decided it's probably better to have explicit deepClone argument (because it's less intrusive). Just like you suggest.
