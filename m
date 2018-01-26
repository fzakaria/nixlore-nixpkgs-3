From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost missing dependency on which
Date: Fri, 26 Jan 2018 11:53:09 +0000
Message-ID: <34263.c360766062@nixpkgs.nixlore.dev>
In-Reply-To: <34263@nixpkgs.nixlore.dev>
References: <34263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34263#issuecomment-360766062
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so the build isn't failing, it's just that there is an error somewhere during it

It seems that the error doesn't affect the build at all, so unless there's a another reason to "fix" this it doesn't really matter. It would easily be fixable by just adding `which` to the derivations `buildInputs` (and adding `which` to the argument list at the top to make it available)
