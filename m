From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.motuclient: move application away from pythonPackages
Date: Wed, 02 Mar 2016 08:42:00 +0000
Message-ID: <13510.c191129997@nixpkgs.nixlore.dev>
In-Reply-To: <13510@nixpkgs.nixlore.dev>
References: <13510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13510#issuecomment-191129997
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I removed the `pkgs` argument (but had to introduce the both `lib` and `fetchurl`), rebased, retested and repushed.
