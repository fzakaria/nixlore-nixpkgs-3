From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: never assert stdenv.isLinux or stdenv.isDarwin
Date: Thu, 15 Mar 2018 07:45:57 +0000
Message-ID: <37029.c373289056@nixpkgs.nixlore.dev>
In-Reply-To: <37029@nixpkgs.nixlore.dev>
References: <37029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37029#issuecomment-373289056
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or hmm, maybe it's actually that `sysdig` declares `darwin` in `meta.platforms` when it shouldn't. Regardless, something to investigate.
