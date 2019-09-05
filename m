From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sasquatch: init
Date: Thu, 05 Sep 2019 07:17:14 +0000
Message-ID: <66600.c528233508@nixpkgs.nixlore.dev>
In-Reply-To: <66600@nixpkgs.nixlore.dev>
References: <66600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66600#issuecomment-528233508
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me. I think it is good to keep the sources separate and not base this package on `squashfstools`. Otherwise, when there is a `squashfstools` update and the patches no longer apply, we either need to wait for upstream Sasquatch to update the patches before we can upgrade `squashfstools`, or we need to disable the `sasquatch` package. Now they can coexist.
