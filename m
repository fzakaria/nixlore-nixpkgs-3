From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: propagatedUserEnvPackages vs. propagatedUserEnvPkgs
Date: Fri, 04 Apr 2014 01:21:58 +0000
Message-ID: <776.c39523574@nixpkgs.nixlore.dev>
In-Reply-To: <776@nixpkgs.nixlore.dev>
References: <776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/776#issuecomment-39523574
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @Phreedom any idea about this? it seems these derivations populate `$out/nix-support/propagated-user-env-packages` properly, but this is odd and non-idiomatic...
