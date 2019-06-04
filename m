From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.strict-rfc3339: init at 0.7
Date: Tue, 04 Jun 2019 12:50:07 +0000
Message-ID: <62313.c498657585@nixpkgs.nixlore.dev>
In-Reply-To: <62313@nixpkgs.nixlore.dev>
References: <62313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62313#issuecomment-498657585
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > that also happens to be a dependency of the jsonschema package, for which a separate PR will be openend soon
> 
> Pretty sure we already have `jsonschema`.
> 
> Also seems to be optional https://github.com/Julian/jsonschema/blob/master/setup.cfg#L40

You are correct.

What I should have said is that, since this is an optional dependency of `jsonschema`, it is a dependency of packages that have `jsonschema[format]` as a requirement.
