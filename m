From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't build nixos-unstable: ...user-environment/share/mime/packages' does not exist!
Date: Fri, 07 Sep 2018 11:57:29 +0000
Message-ID: <46162.c419417110@nixpkgs.nixlore.dev>
In-Reply-To: <46162@nixpkgs.nixlore.dev>
References: <46162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46162#issuecomment-419417110
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused as to what we're supposed to put there. We do want `/share/mime` as it contains other things that should be linked, but we also want `/share/mime/packages` as that contains things that should be linked. Is it right to have both?
