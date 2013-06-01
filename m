From: "mornfall" <mornfall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Mornfall updates
Date: Sat, 01 Jun 2013 15:26:20 +0000
Message-ID: <583.c18791080@nixpkgs.nixlore.dev>
In-Reply-To: <583@nixpkgs.nixlore.dev>
References: <583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583#issuecomment-18791080
X-GitHub-Login: mornfall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binutils change probably doesn't, I believe gold is disabled in the stdenv derivation. The change to glibc does, though. I still don't know how to use cherry-pick -- if you can merge the glibc change to stdenv-updates, that'd be great; I can rebase the patch out of the set then.
