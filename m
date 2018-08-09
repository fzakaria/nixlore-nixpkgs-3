From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Thu, 09 Aug 2018 15:04:11 +0000
Message-ID: <44657.c411789926@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-411789926
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have made all of the requested changes.

The one change I have not made is 

> Do you know if there's a way to set the timeout to infinity?

This is because I am just copying the tests that were run on travis ci.

Otherwise all done and thanks for the help! I have ran all builds with `--option sandbox true`
