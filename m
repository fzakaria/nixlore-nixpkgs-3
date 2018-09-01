From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Deprecate string configureFlags
Date: Sat, 01 Sep 2018 15:23:58 +0000
Message-ID: <45886.c417866727@nixpkgs.nixlore.dev>
In-Reply-To: <45886@nixpkgs.nixlore.dev>
References: <45886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45886#issuecomment-417866727
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg We can additionally deprecate spaces unless the Nix 2.0 thing is in use. (I recall being able to use it on a derivation-by-derivation basis.)

If someone tells me how to do that structured attractive check, I'll add it and fix the title (should be "non-*list*"), and then I think this is ready to go.
