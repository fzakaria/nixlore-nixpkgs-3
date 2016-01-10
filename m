From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildInputs of python3.4 broken by commit
Date: Sun, 10 Jan 2016 20:29:34 +0000
Message-ID: <12300.c170391162@nixpkgs.nixlore.dev>
In-Reply-To: <12300@nixpkgs.nixlore.dev>
References: <12300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12300#issuecomment-170391162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin because they're called in `configureFlagsArray` (`preConfigure`) and are therefore present at build time, at least that's what I think.
