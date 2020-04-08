From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clj-kondo: 2020.03.20 -> 2020.04.05
Date: Wed, 08 Apr 2020 16:43:17 +0000
Message-ID: <84354.c611066391@nixpkgs.nixlore.dev>
In-Reply-To: <84354@nixpkgs.nixlore.dev>
References: <84354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84354#issuecomment-611066391
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for the next reviewer:

according to @hlolli in #83080 the package can't be built because it gets OOM-killed in grahamofborg's build.
I measured the peak memory resource consumption at 25GB when I built it myself.

It builds fine on my system and could be included, as the situation is the same for 2020.03.20
