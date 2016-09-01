From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] accountsservice: refactor package and service
Date: Thu, 01 Sep 2016 13:28:53 +0000
Message-ID: <15893.c244078348@nixpkgs.nixlore.dev>
In-Reply-To: <15893@nixpkgs.nixlore.dev>
References: <15893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15893#issuecomment-244078348
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just implemented the environment variable approach and also bumped the accountsservice to latest version.
- Tested locally
- When changing `mutableUsers` no rebuild should occur anymore

Should be good to merge now.

CC @joachifm @lethalman @fpletz
