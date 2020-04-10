From: "HugoReeves" <HugoReeves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] croc: 8.0.5 -> 8.0.7
Date: Fri, 10 Apr 2020 02:23:40 +0000
Message-ID: <84862.c611844782@nixpkgs.nixlore.dev>
In-Reply-To: <84862@nixpkgs.nixlore.dev>
References: <84862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84862#issuecomment-611844782
X-GitHub-Login: HugoReeves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds on MacOS Catalina and NixOS.
Transfer from NixOS to MacOS worked but transfer from MacOS to NixOS failed multiple times. This may be a local issue and not a croc issue.
@equirosa I did receive the `securing channel...could not secure channel` error multiple times.
I may file a bug report in the croc repo.
Suggest we hold off merging.
