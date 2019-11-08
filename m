From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rng-tools: 6.7 -> 6.8
Date: Fri, 08 Nov 2019 18:59:27 +0000
Message-ID: <73007.c551949679@nixpkgs.nixlore.dev>
In-Reply-To: <73007@nixpkgs.nixlore.dev>
References: <73007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73007#issuecomment-551949679
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `argp-standalone`. It was also mentioned in the changelog in fact.
EDIT: oh only available on x64 -> will fix

I also removed the file copy in postPatch because it doesn't seem to serve any purpose. (?) The file is not installed.
