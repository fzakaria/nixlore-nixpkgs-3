From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave cannot read image (imread)
Date: Sat, 12 Sep 2020 17:04:25 +0000
Message-ID: <54929.c691517588@nixpkgs.nixlore.dev>
In-Reply-To: <54929@nixpkgs.nixlore.dev>
References: <54929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54929#issuecomment-691517588
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This `quantomdepth` flag was added in 2013: https://github.com/NixOS/nixpkgs/commit/8f583cced9baffd717309f685714db799dea687c. I don't think anyone will object to defaulting to 32 - makes sense to me to default to the greatest value. Let's open a PR and iterate the changed paths - build each with `@GrahamcOfBorg build`, there are not too many of them according to `git grep`.
