From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 46 (release-18.03)
Date: Sat, 04 Aug 2018 16:06:44 +0000
Message-ID: <44458.c410459528@nixpkgs.nixlore.dev>
In-Reply-To: <44458@nixpkgs.nixlore.dev>
References: <44458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44458#issuecomment-410459528
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postgresql` is a false positive.  We have 9.6.9 on both master and 18.03.  [Upstream claims](https://www.postgresql.org/about/news/1834/) to have fixed this CVE in 9.6.8 already.  @ckauhaus: I expect you have a blacklist or something.
