From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability Roundup 4
Date: Wed, 12 Oct 2016 12:52:58 +0000
Message-ID: <19481.c253204845@nixpkgs.nixlore.dev>
In-Reply-To: <19481@nixpkgs.nixlore.dev>
References: <19481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19481#issuecomment-253204845
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel we need to patch kcoreaddons with https://quickgit.kde.org/?p=kcoreaddons.git&a=commitdiff&h=96e562d9138c100498da38e4c5b4091a226dde12&o=plain

see: https://www.kde.org/info/security/advisory-20161006-1.txt

I'm not sure how to apply this patch. Could you send in a PR?
