From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pass platform specific find flags for executables (needed by darwin)
Date: Tue, 15 Sep 2015 16:53:41 +0000
Message-ID: <9667.c140460955@nixpkgs.nixlore.dev>
In-Reply-To: <9667@nixpkgs.nixlore.dev>
References: <9667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9667#issuecomment-140460955
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, OK, do you have a suggestion as to how I might fix this in the short term? To be honest, I'm not sure what you meant by saying that it uses whatever tools are in `$PATH`. Installing `findutils` into my profile (and thus making it available in my `$PATH`) did not fix the error. Nor should it, would I think, because that would mean that the expressions for `zlib` and `perl` are being built in an impure environment.
