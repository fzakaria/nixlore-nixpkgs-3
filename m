From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More helpful message when refusing to evaluate "broken" package
Date: Thu, 01 May 2014 10:50:25 +0000
Message-ID: <2455.c41899439@nixpkgs.nixlore.dev>
In-Reply-To: <2455@nixpkgs.nixlore.dev>
References: <2455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2455#issuecomment-41899439
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, isn't the eval error list full of _non-errors_, like refusing to build broken/unsupported packages?

The O(n) comment was only partly a joke, because if the list contents is mostly about broken/unsupported package anyway, it doesn't matter how short we make the additional help message; real errors will still be hidden in the myriad of non-errors.
