From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Change stdenv on darwin to not set NIX_ENFORCE_PURITY
Date: Thu, 29 May 2014 15:29:24 +0000
Message-ID: <2788.c44544996@nixpkgs.nixlore.dev>
In-Reply-To: <2788@nixpkgs.nixlore.dev>
References: <2788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2788#issuecomment-44544996
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is the right thing to do for now, clangStdenv is unusable on darwin as it is. If we ever manage to make darwin pure that will be great, but for now we have to take this hit.
