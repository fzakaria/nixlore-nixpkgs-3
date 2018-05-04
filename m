From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.yowsup: 2.5.2 -> 2.5.7
Date: Fri, 04 May 2018 06:19:46 +0000
Message-ID: <39926.c386514259@nixpkgs.nixlore.dev>
In-Reply-To: <39926@nixpkgs.nixlore.dev>
References: <39926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39926#issuecomment-386514259
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if yowsup pins `six==1.10` it might work just fine with 1.11. Did you try simply dropping the version pinning?
