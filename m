From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Manual: Explicitly mark commands that require to be run as root
Date: Thu, 26 May 2016 09:36:49 +0000
Message-ID: <15589.c221824350@nixpkgs.nixlore.dev>
In-Reply-To: <15589@nixpkgs.nixlore.dev>
References: <15589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15589#issuecomment-221824350
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, `#` vs `$` is very opaque, I'd rather go for `$` and `$ sudo`. Having said that, I think this PR is an improvement (once merge conflicts are resolved).
