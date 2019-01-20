From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.109 -> 1.00.110
Date: Sun, 20 Jan 2019 02:28:56 +0000
Message-ID: <54207.r194376675@nixpkgs.nixlore.dev>
In-Reply-To: <54207@nixpkgs.nixlore.dev>
References: <54207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54207#pullrequestreview-194376675
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like the only intentional change is https://github.com/FreeTDS/freetds/compare/ef0472e4ad835defbde111c87a3119d5b515b0c9...05ec80fc3633e3cc2f62c346568951ec5836f138

The intended change is https://github.com/FreeTDS/freetds/compare/ef0472e4ad835defbde111c87a3119d5b515b0c9...05ec80fc3633e3cc2f62c346568951ec5836f138. I'm not sure about change to tds_willconvert.h, so I reported it in FreeTDS/freetds#251. We can merge anyway, I think.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
