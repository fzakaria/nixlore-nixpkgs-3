From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Sat, 27 Dec 2014 16:44:29 +0000
Message-ID: <2281.c68183388@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-68183388
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're paranoid, it's enough to check any build with a non-PGO gcc, as the output should certainly be the same up to the hashes, only PGO gcc will be faster.
