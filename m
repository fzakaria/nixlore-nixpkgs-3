From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build
Date: Fri, 16 Aug 2019 09:31:48 +0000
Message-ID: <66670.c521949476@nixpkgs.nixlore.dev>
In-Reply-To: <66670@nixpkgs.nixlore.dev>
References: <66670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66670#issuecomment-521949476
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's just not meant to be run that way, you don't have any packages. The plugin wrapping was done in the wrapper even before the recent #65399 stuff too, although I guess that could be moved if there was an actual use-case.
