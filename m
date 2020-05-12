From: "gnprice" <gnprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: Use optimizations, for a 25% speedup.
Date: Tue, 12 May 2020 07:01:18 +0000
Message-ID: <84072.c627153231@nixpkgs.nixlore.dev>
In-Reply-To: <84072@nixpkgs.nixlore.dev>
References: <84072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84072#issuecomment-627153231
X-GitHub-Login: gnprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh and @jtojnar for the reviews! Pushed a version that makes all the suggested changes from the last round of review. Please take a look.

Tested this new version of this PR on all Python versions -- attributes python39, python38, python37, python36, python35, python27 -- and the build logs show the intended changes are present. I haven't re-run benchmarks, because the changes from the previous version of this PR are only in how the patches are organized and applied, and the resulting build is unchanged.
