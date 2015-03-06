From: "dehaas-j" <dehaas-j@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updated Arduino to 1.6.0
Date: Fri, 06 Mar 2015 15:25:41 +0000
Message-ID: <6657.c77576557@nixpkgs.nixlore.dev>
In-Reply-To: <6657@nixpkgs.nixlore.dev>
References: <6657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6657#issuecomment-77576557
X-GitHub-Login: dehaas-j
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think partly my unfamiliarity with packaging with Nix was to blame for using `gccRaw = gcc.cc`. I am now using `stdenv.cc.cc` instead (as is done in the `skype` package for instance)
