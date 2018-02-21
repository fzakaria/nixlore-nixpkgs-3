From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross glibc retains references to static gcc
Date: Wed, 21 Feb 2018 13:01:18 +0000
Message-ID: <35251.c367318322@nixpkgs.nixlore.dev>
In-Reply-To: <35251@nixpkgs.nixlore.dev>
References: <35251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35251#issuecomment-367318322
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... why does Scrt1.o have path references/strings, anyway?

This may be specific to glibc 2.27 and/or gcc 7, which aren't used by other cross configurations... at least on master.
