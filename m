From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnunet: 0.11.8 -> 0.12.0
Date: Thu, 26 Dec 2019 17:56:23 +0000
Message-ID: <76309.c569102798@nixpkgs.nixlore.dev>
In-Reply-To: <76309@nixpkgs.nixlore.dev>
References: <76309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76309#issuecomment-569102798
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keeping 0.11 around will be unnecessary. Almost all public bootstrap peers have been updated to 0.12. And the only other up-to-date packages for Arch and Homebrew do not keep around an old version. To clarify: every minor version change will be incompatible with the previous one: 0.10, 0.9, 0.8 ... are all incompatible with the latest gnunet.
https://www.archlinux.org/packages/community/x86_64/gnunet/
https://formulae.brew.sh/formula/gnunet#default
