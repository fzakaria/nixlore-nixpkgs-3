From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Monit 5.8
Date: Fri, 09 May 2014 20:51:11 +0000
Message-ID: <2492.c42712343@nixpkgs.nixlore.dev>
In-Reply-To: <2492@nixpkgs.nixlore.dev>
References: <2492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2492#issuecomment-42712343
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra apologies, I don't have a pure nixos buildhost yet :cry:. Soon though :smile:

This seems to fix it, the binary it produces has a good `ldd` output. I restored the previous config flags.
