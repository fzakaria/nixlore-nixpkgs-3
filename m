From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.pandas: parallelize build
Date: Fri, 20 Mar 2020 21:55:59 +0000
Message-ID: <83004.c601926978@nixpkgs.nixlore.dev>
In-Reply-To: <83004@nixpkgs.nixlore.dev>
References: <83004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83004#issuecomment-601926978
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that it doesn't matter for most packages, I just figured it shouldn't have any disadvantages either. Well, maybe it could cause hard-to-debug issues.

As an aside: I don't quite understand why or where the `$NIX_BUID_CORES` in this PR is even evaluated, but testing shows that it works.
