From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New OpenSSL vulnerabilities
Date: Fri, 08 Aug 2014 07:18:16 +0000
Message-ID: <3485.c51570521@nixpkgs.nixlore.dev>
In-Reply-To: <3485@nixpkgs.nixlore.dev>
References: <3485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3485#issuecomment-51570521
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti staging is a good idea, but some changes like glibc CVE or fontconfig regression fix went into staging and not yet merged in master. Hope this situation will change. Not merging stuff into master because of mass rebuilds is getting annoying.
So staging is rebuilding the world, I don't get why master can't at this point @edolstra
