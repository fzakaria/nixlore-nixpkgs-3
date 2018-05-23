From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: fix cross compiling for v4, v5, v6.
Date: Wed, 23 May 2018 20:04:39 +0000
Message-ID: <40604.c391478579@nixpkgs.nixlore.dev>
In-Reply-To: <40604@nixpkgs.nixlore.dev>
References: <40604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40604#issuecomment-391478579
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I hadn't seen this since before it was a PR I think. Turns out there's no duplicated work, however, as I've just been reformatting things while not breaking hashes for the most part.

Also I've been thinking about (though it should help with both) build == host != target, as opposed to build != hsot == target.
