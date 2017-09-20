From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Wed, 20 Sep 2017 14:39:57 +0000
Message-ID: <27394.c330872954@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-330872954
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that the latest changes go a bit too far in terms of verbosity, the function description now takes a full page in my browser. In most cases it's enough to document the parameter names and types and then expand in the description and examples in case it's not clear what those parameters are doing.

How about changing the output to be `lists.findSingle — pred: (a -> Bool) -> default: a -> multiple: a -> [a] -> a`? With named arguments it makes it easier to reference them in the function description.
