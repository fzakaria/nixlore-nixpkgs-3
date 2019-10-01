From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add lib.kernel
Date: Tue, 01 Oct 2019 10:07:28 +0000
Message-ID: <70157.c536966908@nixpkgs.nixlore.dev>
In-Reply-To: <70157@nixpkgs.nixlore.dev>
References: <70157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70157#issuecomment-536966908
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think package-specific functions should be in `lib`. `lib` should be generic.
