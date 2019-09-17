From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k2pdfopt: Fix build and clean up
Date: Tue, 17 Sep 2019 13:23:05 +0000
Message-ID: <68705.c532218424@nixpkgs.nixlore.dev>
In-Reply-To: <68705@nixpkgs.nixlore.dev>
References: <68705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68705#issuecomment-532218424
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed it to 19.09 in c9453e32b0d33a5ec641ef923708a66da3e74001

@teto Check out the release-19.09 branch, `git cherry-pick -x 740d4c2`, test it, then `git push` (maybe make sure you only push this single commit with `git log` beforehand though) :)
