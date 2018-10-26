From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.22 -> 1.23
Date: Fri, 26 Oct 2018 23:36:23 +0000
Message-ID: <49191.c433569803@nixpkgs.nixlore.dev>
In-Reply-To: <49191@nixpkgs.nixlore.dev>
References: <49191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49191#issuecomment-433569803
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd want to look at how Hylafax uses fakeroot to determine whether there's any real risk here; if it looks like there is, I'll submit a separate PR with a backport.
