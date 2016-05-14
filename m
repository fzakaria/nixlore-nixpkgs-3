From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: better support multiple hash types
Date: Sat, 14 May 2016 18:14:17 +0000
Message-ID: <15441.c219234995@nixpkgs.nixlore.dev>
In-Reply-To: <15441@nixpkgs.nixlore.dev>
References: <15441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15441#issuecomment-219234995
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, right, it isn't mass-rebuild (I thought it did s/sha512/sha256/, but it really _adds_ sha256).

But how important is it to have sha512 _now_, as opposed to waiting one more release cycle (6 months)? I'm asking seriously, I don't know what kind of risk it poses.

Another possibility, IMHO, would be to backport sha512 support to Nix 1.10, the version used on NixOS 15.09.

Anyway, I'm not _against_ this patch. I just said I was _unsure_ about the 1st commit, as I explained above.
