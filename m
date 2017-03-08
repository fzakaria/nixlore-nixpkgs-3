From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Precision strike
Date: Wed, 08 Mar 2017 19:05:35 +0000
Message-ID: <23560.c285136028@nixpkgs.nixlore.dev>
In-Reply-To: <23560@nixpkgs.nixlore.dev>
References: <23560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23560#issuecomment-285136028
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that should be fine. IIRC it's used in nuke-refs (which I copied from) because that requires lookahead, but this doesn't so I'll replace it with sed.
