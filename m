From: "trane" <trane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make scala versions explicit
Date: Thu, 03 Mar 2016 22:29:24 +0000
Message-ID: <13622.c191995405@nixpkgs.nixlore.dev>
In-Reply-To: <13622@nixpkgs.nixlore.dev>
References: <13622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13622#issuecomment-191995405
X-GitHub-Login: trane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only reason I see left to merge this is that testing multiple versions of compilers on the same host without needing to do overrides. Not much of a reason, imo.

I see that for my TravisCI example, that could be done with different nix profiles utilizing pinned channels.

I think it makes sense to add a `scala_2_11` link, though. Thoughts?
