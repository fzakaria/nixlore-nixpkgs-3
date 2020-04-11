From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: unable to build k3s
Date: Sat, 11 Apr 2020 18:42:24 +0000
Message-ID: <85010.c612487198@nixpkgs.nixlore.dev>
In-Reply-To: <85010@nixpkgs.nixlore.dev>
References: <85010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85010#issuecomment-612487198
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @ngerstle, the original derivation I merged had some issues, which I fixed in https://github.com/NixOS/nixpkgs/pull/84384.

It looks like you're on nixpkgs commit 9b0d2f3fd15, which doesn't have the fix yet, only the original broken derivation.
