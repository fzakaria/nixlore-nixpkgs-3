From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] add gstreamer 1.2.1
Date: Thu, 09 Jan 2014 12:39:24 +0000
Message-ID: <1403.c31926835@nixpkgs.nixlore.dev>
In-Reply-To: <1403@nixpkgs.nixlore.dev>
References: <1403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1403#issuecomment-31926835
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably. I don't know from memory if there were any other useful changes in the gstreamer-1.0 branch, but I suppose we can merge/cherry-pick them later.

As for `withSystemLibav`, I'm sure it's very unlikely to cause problems. Even ABI breakage doesn't matter with nix rebuilding everything anyway.
