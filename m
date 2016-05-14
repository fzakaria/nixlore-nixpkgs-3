From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gd: 2.0.35 -> 2.1.1
Date: Sat, 14 May 2016 05:36:22 +0000
Message-ID: <15323.c219202159@nixpkgs.nixlore.dev>
In-Reply-To: <15323@nixpkgs.nixlore.dev>
References: <15323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15323#issuecomment-219202159
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully built all but one package (`hhvm`, too large for me to tackle) that directly depends on `gd`. Per the changelog, this should be safe, so barring objections, I'll merge this soon.
