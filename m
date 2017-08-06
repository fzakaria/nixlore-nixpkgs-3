From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Sun, 06 Aug 2017 13:34:50 +0000
Message-ID: <27159.c320507364@nixpkgs.nixlore.dev>
In-Reply-To: <27159@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#issuecomment-320507364
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if we have a general problem with our ruby packaging or only in conjunction with Gitlab.

17.09 will be branched of on 31. August. This is the deadline for me to having it at least marked as broken for 17.09. It will be released at the end of September at which point we should have removed Gitlab from the docs and mentioned it in the release notes if we haven't got it working yet. We can always backport fixes to 17.09 after the branchoff or even after the release.
