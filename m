From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build
Date: Fri, 16 Aug 2019 07:27:38 +0000
Message-ID: <66670.c521914952@nixpkgs.nixlore.dev>
In-Reply-To: <66670@nixpkgs.nixlore.dev>
References: <66670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66670#issuecomment-521914952
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper installs rstudio. I only have `(rstudioWrapper.override { packages = [...]; });` in my config. It also takes an optional rstudio parameter.
