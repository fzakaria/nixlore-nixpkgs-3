From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing libtiff : Network is unreachable
Date: Fri, 26 Jun 2015 16:37:51 +0000
Message-ID: <8516.c115748684@nixpkgs.nixlore.dev>
In-Reply-To: <8516@nixpkgs.nixlore.dev>
References: <8516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8516#issuecomment-115748684
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Information from `~/*`  wouldn't be used during nix builds.
- Since f40c885a34c on staging, libtiff won't be using svn to fetch patches. You can pick that commit to work around your problems.
