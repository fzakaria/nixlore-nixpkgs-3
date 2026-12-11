From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] openssl: 3.5 -> 4.1
Date: Fri, 11 Dec 2026 12:54:55 +0000
Message-ID: <600497.c7621123702@nixpkgs.nixlore.dev>
In-Reply-To: <600497@nixpkgs.nixlore.dev>
References: <600497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600497#issuecomment-7621123702
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211125455.W-LZbHNGoq-ZDgEgETt_jQ2NefUSjgWVCgGwgXtosRs@z>

We are doing 4.1 because 4.2 will be the next LTS and releases relatively shortly before our 27.05 release. The idea is to do the 3.5 -> 4.1 migration now, fix issues, and then do the smaller upgrade 4.1 -> 4.2 before the release and hopefully have less issues then
