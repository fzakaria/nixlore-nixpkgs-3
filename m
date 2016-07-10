From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildEnv: support force-creating all directories and symlinking only files
Date: Sun, 10 Jul 2016 00:38:16 +0000
Message-ID: <4621.c231563747@nixpkgs.nixlore.dev>
In-Reply-To: <4621@nixpkgs.nixlore.dev>
References: <4621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4621#issuecomment-231563747
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened a PR that creates directories for all pathsToLink (https://github.com/NixOS/nixpkgs/pull/16828). While it not exactly follows this proposal, it may fix the issue when names are known ahead of time (`pathsToLink = [ "/" "/real/directory" ]`).
