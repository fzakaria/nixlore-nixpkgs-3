From: "monacoremo" <monacoremo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: split the (mostly empty) runtime dependencies of static builds into a separate output
Date: Mon, 18 May 2020 07:30:42 +0000
Message-ID: <87879.c629998797@nixpkgs.nixlore.dev>
In-Reply-To: <87879@nixpkgs.nixlore.dev>
References: <87879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87879#issuecomment-629998797
X-GitHub-Login: monacoremo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 I've tested it with 1.0.2, the version check was not needed and I removed it.

I also renamed the new output from `openssldir` to `etc`, as it also contains the ENGINESDIR and reflects the content better, I think.
