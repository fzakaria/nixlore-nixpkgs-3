From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: Add gssapi patch used by other major distros
Date: Sun, 03 Jan 2016 22:48:04 +0000
Message-ID: <12079.c168549229@nixpkgs.nixlore.dev>
In-Reply-To: <12079@nixpkgs.nixlore.dev>
References: <12079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12079#issuecomment-168549229
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, updated so it fetches the patch from a matching upstream.  The "canonical" upstream location doesn't offer a patch that's normalized for openssh 6.9p1, so I'm borrowing the debian source location.

@jagajaga should this be an additional openssh variant beyond openssh_with_kerberos?
