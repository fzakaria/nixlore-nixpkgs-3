From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.10.0 -> 0.11.0
Date: Fri, 12 Oct 2018 17:43:07 +0000
Message-ID: <48066.c429404925@nixpkgs.nixlore.dev>
In-Reply-To: <48066@nixpkgs.nixlore.dev>
References: <48066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48066#issuecomment-429404925
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well this is ready for merging IMHO.
Let's keep the alias for potential out-of-tree usage. At the very least it will be a pointer to the new arrow-cpp lib for someone using parquet-cpp out of the nixpkgs tree and encountering build errors.
