From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms: fix cve-2013-4276
Date: Sun, 25 Sep 2016 14:00:58 +0000
Message-ID: <18951.c249423401@nixpkgs.nixlore.dev>
In-Reply-To: <18951@nixpkgs.nixlore.dev>
References: <18951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18951#issuecomment-249423401
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc lcms < 2.5 is affected, this includes nixpkgs.lcms but not nixpkgs.lcms2 which was v2.7. the lcms 2.7 -> 2.8 upgrade is not security relevant and therefor should be not part of 16.09.
