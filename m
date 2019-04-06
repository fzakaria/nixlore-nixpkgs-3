From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Workaround to make `which` a run-time dependency
Date: Sat, 06 Apr 2019 23:54:10 +0000
Message-ID: <58989.r223560386@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989#pullrequestreview-223560386
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It seems like the path to `which` is correctly picked up by the build, but it doesn't appear in plaintext in any of the installed files. The problem shows up if `which` gets garbage collected or not downloaded from binary cache.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
