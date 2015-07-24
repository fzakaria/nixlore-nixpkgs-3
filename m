From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: including syslimits.h fails if glibc is in build inputs
Date: Fri, 24 Jul 2015 12:59:33 +0000
Message-ID: <8962.c124512231@nixpkgs.nixlore.dev>
In-Reply-To: <8962@nixpkgs.nixlore.dev>
References: <8962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8962#issuecomment-124512231
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And I wonder, why do we use `-isystem` instead of `-I`?
