From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Wed, 15 Aug 2018 12:06:07 +0000
Message-ID: <45061.c413178096@nixpkgs.nixlore.dev>
In-Reply-To: <45061@nixpkgs.nixlore.dev>
References: <45061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45061#issuecomment-413178096
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't python3 only right? If that is the case, the commit message should have the `pythonPackages` prefix.

@GrahamcOfBorg build python2Packages.git-annex-adapter python3Packages.git-annex-adapter
