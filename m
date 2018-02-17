From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] hardening: fix #18995
Date: Sat, 17 Feb 2018 01:40:57 +0000
Message-ID: <28029.c366405121@nixpkgs.nixlore.dev>
In-Reply-To: <28029@nixpkgs.nixlore.dev>
References: <28029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28029#issuecomment-366405121
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed.

If @cstrahan is out of gas on this issue I can pick it up (I started implementing a similar thing independently, but this is better).

Also, I think nixpkgs gcc should fail when flags get overridden. Sure, the stuff will break, but its better to have stuff loudly broken than to have lingering security issues because we optimized something we shouldn't have.
