From: "cstich" <cstich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] julia: 1.1 -> 1.3
Date: Thu, 27 Feb 2020 13:42:21 +0000
Message-ID: <79174.c591976885@nixpkgs.nixlore.dev>
In-Reply-To: <79174@nixpkgs.nixlore.dev>
References: <79174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79174#issuecomment-591976885
X-GitHub-Login: cstich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@twhitehead How do I selectively disable tests for julia? 
Also `HOME` is set to `"$NIX_BUILD_TOP"`. And I do not know why `USER` is set to `root`, I just copied things from version 1.1 over to this. At some point this whole expression could probably use a re-write but I unfortunately do not have time for this right now.
