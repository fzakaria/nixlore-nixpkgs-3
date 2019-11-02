From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: 4.1.0 -> 4.1.2, addressing CVE-2019-14491, CVE-2019-14492 & CVE-2019-15939
Date: Sat, 02 Nov 2019 21:44:25 +0000
Message-ID: <72600.c549083949@nixpkgs.nixlore.dev>
In-Reply-To: <72600@nixpkgs.nixlore.dev>
References: <72600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72600#issuecomment-549083949
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Haven't decided what to do about 19.09 yet. Could just bump it similarly, but I do know the necessary patches for the issues.



@risicle  If it is effectively the same I'd prefer bumping the version. Less moving parts. Simpler since we might not be missing things by accident. If it brings change of API/behavior then we should apply patches.
