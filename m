From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Compile glibc without -fstack-protector.
Date: Fri, 22 Jun 2012 22:10:49 +0000
Message-ID: <1.c6519494@nixpkgs.nixlore.dev>
In-Reply-To: <1@nixpkgs.nixlore.dev>
References: <1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1#issuecomment-6519494
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, what is actually gained by disabling stack protection in Glibc? Sure, we don't turn it on in other packages, but does that affect stack protection in Glibc functions?
