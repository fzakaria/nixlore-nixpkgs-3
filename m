From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation returns a derivation without .override capability
Date: Wed, 10 Sep 2014 08:00:53 +0000
Message-ID: <4017.c55082945@nixpkgs.nixlore.dev>
In-Reply-To: <4017@nixpkgs.nixlore.dev>
References: <4017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4017#issuecomment-55082945
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can however add a .overrideDerivation to makeOverridable. Even if makeOverridable is meant for functions, we should of course look at the reality that we use functions to return derivations. Such a `foo.overrideDerivation` make sense in my opinion.
