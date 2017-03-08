From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Precision strike
Date: Wed, 08 Mar 2017 19:20:58 +0000
Message-ID: <23560.c285140462@nixpkgs.nixlore.dev>
In-Reply-To: <23560@nixpkgs.nixlore.dev>
References: <23560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23560#issuecomment-285140462
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm done. This assumes it's GNU sed, I hope that's okay. This is because of inconsistency across sed implementations in terms of handling the `-i` flag — I remember encountering issues with using `-i` on OSX sed in the past.
