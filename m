From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: Fix unstable patch URL
Date: Wed, 30 Oct 2019 21:56:20 +0000
Message-ID: <72301.c548129748@nixpkgs.nixlore.dev>
In-Reply-To: <72301@nixpkgs.nixlore.dev>
References: <72301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72301#issuecomment-548129748
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized this should not have been a rebuild. Can just set `name = "11.patch"` in `fetchurl` instead.
