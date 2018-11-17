From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metrics.nix: add a metrick for the current number of packages as seen by nix-env
Date: Sat, 17 Nov 2018 10:38:14 +0000
Message-ID: <49863.c439607048@nixpkgs.nixlore.dev>
In-Reply-To: <49863@nixpkgs.nixlore.dev>
References: <49863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49863#issuecomment-439607048
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about just nix-env -f ${nixpkgs} -qa | wc -l

The results differ slightly, but that is not particularly important. Changed.

> Also, I'd prefer the name "count" instead of "number"

Done.
