From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc_multi: fix ldd on x86_64
Date: Thu, 24 Apr 2014 20:42:08 +0000
Message-ID: <2354.c41329526@nixpkgs.nixlore.dev>
In-Reply-To: <2354@nixpkgs.nixlore.dev>
References: <2354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2354#issuecomment-41329526
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is required to make x86-64 binaries to work with Steam. However, it triggers quite an expensive rebuild because almost everything else indirectly depends on it. 

I think this change might have to go into the stdenv updates branch first.

I need some help of other to properly review this and judge what the best integration pattern will be. Maybe @edolstra knows?
