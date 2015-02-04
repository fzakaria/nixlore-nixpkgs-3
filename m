From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] New darwin stdenv
Date: Wed, 04 Feb 2015 16:13:04 +0000
Message-ID: <6131.c72883434@nixpkgs.nixlore.dev>
In-Reply-To: <6131@nixpkgs.nixlore.dev>
References: <6131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6131#issuecomment-72883434
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, the previous stdenv looked up the SDK root using `/usr/bin/xcrun --show-sdk-path`, so it didn't require the command line tools.
