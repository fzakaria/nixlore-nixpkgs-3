From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 52: php-7.2.8: 1 advisory
Date: Sat, 17 Nov 2018 16:00:19 +0000
Message-ID: <50368.c439627396@nixpkgs.nixlore.dev>
In-Reply-To: <50368@nixpkgs.nixlore.dev>
References: <50368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50368#issuecomment-439627396
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ckauhaus BTW, two points to raise:
 * @Infinisil [points out](https://github.com/NixOS/nixpkgs/pull/50377#issuecomment-439626967) that 18.03 is now EOL, so I guess this should not have been flagged by vulnix
 * But actually darwin *was* affected by the vulnerability in 18.09 and unstable. I'm not sure, maybe it'd be possible to make vulnix evaluate with `stdenv.isDarwin` too? I must say I have no idea how it works internally.
