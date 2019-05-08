From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia_x11: 415.27 -> 418.43 - backport from master
Date: Wed, 08 May 2019 20:11:42 +0000
Message-ID: <61140.c490633128@nixpkgs.nixlore.dev>
In-Reply-To: <61140@nixpkgs.nixlore.dev>
References: <61140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61140#issuecomment-490633128
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks fine, though `418.74` was released recently, so it might be better to create a PR for `418.74` before cherry-picking it here to also backport.

See #61164.
