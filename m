From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] travis-nox-review-pr: Try to detect if the build ran out of memory
Date: Sat, 20 Jun 2015 21:02:57 +0000
Message-ID: <8436.c113819407@nixpkgs.nixlore.dev>
In-Reply-To: <8436@nixpkgs.nixlore.dev>
References: <8436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8436#issuecomment-113819407
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, here's a working version. An example build failure (deliberately rigged to OOM) is at: https://travis-ci.org/NixOS/nixpkgs/builds/67677096
