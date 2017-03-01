From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage fails to build
Date: Wed, 01 Mar 2017 07:06:30 +0000
Message-ID: <23304.c283262317@nixpkgs.nixlore.dev>
In-Reply-To: <23304@nixpkgs.nixlore.dev>
References: <23304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23304#issuecomment-283262317
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it is not compatible with the GMP library it gets linked to. An upgrade to 7.5.1 could resolve this problem.
