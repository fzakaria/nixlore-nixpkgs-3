From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add deja-dup
Date: Wed, 04 Oct 2017 10:12:32 +0000
Message-ID: <29955.c334111081@nixpkgs.nixlore.dev>
In-Reply-To: <29955@nixpkgs.nixlore.dev>
References: <29955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29955#issuecomment-334111081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok,libdeja isn't built together with deja-dup?

It is but it is in uncommon location, therefore not included in the search path. That is why `$out/lib/deja-dup` needs to be appended to rpath manually.
