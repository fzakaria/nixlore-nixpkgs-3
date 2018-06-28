From: "xvapx" <xvapx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.cheroot: fixed tests
Date: Thu, 28 Jun 2018 08:21:51 +0000
Message-ID: <42716.c400953589@nixpkgs.nixlore.dev>
In-Reply-To: <42716@nixpkgs.nixlore.dev>
References: <42716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42716#issuecomment-400953589
X-GitHub-Login: xvapx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, I'm having the same problem, but it was there before this patch.
I was trying to build and test cheroot before trying to add setuptools_scm_git_archive, which is not packaged in nixpkgs.
