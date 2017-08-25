From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.5.3 -> 5.6.0
Date: Fri, 25 Aug 2017 21:04:06 +0000
Message-ID: <28485.c325033931@nixpkgs.nixlore.dev>
In-Reply-To: <28485@nixpkgs.nixlore.dev>
References: <28485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28485#issuecomment-325033931
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I addressed CVE-2017-11185 separately to avoid bumping minor versions in 17.03 https://github.com/NixOS/nixpkgs/commit/ad7439fbd1aa06fbf24229be5d3de62330e38d4b
(so no further backport is needed)
