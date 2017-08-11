From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.1.22 -> 2.1.23
Date: Fri, 11 Aug 2017 13:15:46 +0000
Message-ID: <28101.c321809177@nixpkgs.nixlore.dev>
In-Reply-To: <28101@nixpkgs.nixlore.dev>
References: <28101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28101#issuecomment-321809177
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd say we start with this PR and without `--enable-gpg-is-gpg2` and see if someting breaks. We can always ~revert~ enable it before the branchoff or the release eventually. :+1:
