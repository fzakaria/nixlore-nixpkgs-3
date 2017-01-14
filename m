From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: `xz.bin` should be native input---accidentally worked because `bin`
Date: Sat, 14 Jan 2017 18:19:44 +0000
Message-ID: <21887.c272642536@nixpkgs.nixlore.dev>
In-Reply-To: <21887@nixpkgs.nixlore.dev>
References: <21887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21887#issuecomment-272642536
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An easy check for a mass rebuild is `nix-instantiate -A stdenv.outPath --eval` with and without the patch.

(I'd really like to reconsider disabling travis...)
