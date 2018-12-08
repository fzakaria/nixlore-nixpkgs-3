From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.25 -> 9.26
Date: Sat, 08 Dec 2018 21:49:34 +0000
Message-ID: <51746.c445492497@nixpkgs.nixlore.dev>
In-Reply-To: <51746@nixpkgs.nixlore.dev>
References: <51746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51746#issuecomment-445492497
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, under 500 rebuilds per platform is not a mass rebuild. `ghostscript` can go to master.
All mass rebuilds go to staging, and security-related should be picked to staging-next rather sooner than later.
