From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Precision strike
Date: Sat, 11 Mar 2017 23:16:24 +0000
Message-ID: <23560.c285908050@nixpkgs.nixlore.dev>
In-Reply-To: <23560@nixpkgs.nixlore.dev>
References: <23560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23560#issuecomment-285908050
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann this is an awful hackup of what it could look like (sans stdenv integration, so the hook still needs to be added to inputs manually): https://github.com/joachifm/nixpkgs/tree/remove-reference-to-setup-hook An actual implementation I think would end up unifying the two and add some checks for robustness and whatnot, but the demo seems to work.

Not sure if it'll be used enough to warrant this sort of integration, though it'd save quite a bit of boilerplate.
