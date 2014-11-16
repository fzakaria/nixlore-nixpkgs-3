From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while querying the derivation named `distcc-links-wrapper':
Date: Sun, 16 Nov 2014 12:43:42 +0000
Message-ID: <5002.c63217711@nixpkgs.nixlore.dev>
In-Reply-To: <5002@nixpkgs.nixlore.dev>
References: <5002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5002#issuecomment-63217711
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked through git log -p for commits that might be related and my first find was this: 79d0d7b4376b3fbc9ccdda7d95ed0b39b37ffc63

I've also seen a commit that fixed the problem for ccache: 6fff0af6c374a3bb9f93b26aa202ad5f6f60cd7e

CC @edolstra @vcunat
