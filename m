From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Switch Nixpkgs to using more NetBSD stuff for MUSL
Date: Wed, 06 Jun 2018 03:34:57 +0000
Message-ID: <41320.c394929628@nixpkgs.nixlore.dev>
In-Reply-To: <41320@nixpkgs.nixlore.dev>
References: <41320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41320#issuecomment-394929628
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may not be necessary any more but it definitely was at one point. The NetBSD derivations are built on top of this so they need those defines to avoid compatibility issues. This is supposed to get you to a BSD-compatible system. I can look into either disabling the default or making it optional though.
