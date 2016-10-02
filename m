From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.mccabe fixup, hypothesis: 3.1.0 -> 3.5.2, flake8: 2.5.4 -> 2.6.2
Date: Sun, 02 Oct 2016 13:17:55 +0000
Message-ID: <19158.c250970864@nixpkgs.nixlore.dev>
In-Reply-To: <19158@nixpkgs.nixlore.dev>
References: <19158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19158#issuecomment-250970864
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe Nix hits travis hard enough that stuff doesn't get run immediately? https://travis-ci.org/NixOS/nixpkgs/builds/164410021 suggests that the three actual checks all ran in < 3 minutes, but that the "total time" was 7+---so maybe that 4 minute discrepancy is the "pending" time?

That's totally possible and I consider that normal.

I just wonder if  ignored the existing Travis faiure or just didn't wait
for the failure to happen.
