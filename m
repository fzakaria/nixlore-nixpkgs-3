From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpfr update
Date: Fri, 27 Apr 2018 15:19:47 +0000
Message-ID: <39578.c385002708@nixpkgs.nixlore.dev>
In-Reply-To: <39578@nixpkgs.nixlore.dev>
References: <39578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39578#issuecomment-385002708
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebuild sage from the ground up with this patch applied, rebuilding ~650 packages without problem. Together with the fact that arch already switched, I think its reasonably safe to merge this into staging and see what happens.
