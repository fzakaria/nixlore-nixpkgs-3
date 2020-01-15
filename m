From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dyncall: 1.0 -> 1.1
Date: Wed, 15 Jan 2020 13:09:19 +0000
Message-ID: <77750.c574652490@nixpkgs.nixlore.dev>
In-Reply-To: <77750@nixpkgs.nixlore.dev>
References: <77750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77750#issuecomment-574652490
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.  Looks like installing headers ourselves and such is still needed, and in-tree packages as well as a small test project seem to still work.

@GrahamcOfBorg build dyncall criterion boxfort
