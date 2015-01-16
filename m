From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell-ng: don't use cpphs by default on darwin
Date: Fri, 16 Jan 2015 08:48:08 +0000
Message-ID: <5792.c70224311@nixpkgs.nixlore.dev>
In-Reply-To: <5792@nixpkgs.nixlore.dev>
References: <5792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5792#issuecomment-70224311
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley committed a similar change in 268da0167788160a9136df88771a5792374e5a5e, so I assumed that `cpphs` would be required on Darwin, but apparently that's just the case when building with the new Clang-based environment?
