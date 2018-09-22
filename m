From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php: Refactor so we can upgrade PHP per platform
Date: Sat, 22 Sep 2018 18:07:24 +0000
Message-ID: <47162.c423762614@nixpkgs.nixlore.dev>
In-Reply-To: <47162@nixpkgs.nixlore.dev>
References: <47162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47162#issuecomment-423762614
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xeji Yeah, I agree. But I also don't like the thought of not being upgrade the users on stable linuxes.

I pushed a fixup that we can try with on darwin on `php71`.

I also sent a PR to ofborg to be able to trigger darwin builds myself...
