From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update-source: init at 0.3.0
Date: Wed, 22 Mar 2017 05:39:44 +0000
Message-ID: <22660.c288303792@nixpkgs.nixlore.dev>
In-Reply-To: <22660@nixpkgs.nixlore.dev>
References: <22660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22660#issuecomment-288303792
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra, can you please comment? I'm trying not to pester you too frequently but you're the only person who can unblock this, and it's been over a month with no word. I could try getting other admins to +1 the PR, but without your OK it runs the risk of getting reverted again.

To answer your question @joachifm, no I don't believe it's necessary to standardise on one such tool right now. The original PR discussed at length people's different wishes / goals for this kind of tool, and trying to please everyone at once _before_ anyone can use a tool seems like a sure way to get nothing done. Just as there are dozens of packages _in_ nix which accomplish similar things, it doesn't seem reasonable that nix require only one tool which is capable of updating package definitions.
