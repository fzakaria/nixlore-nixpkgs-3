From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: init vis at 0.2x (nightly)
Date: Fri, 15 Apr 2016 18:44:38 +0000
Message-ID: <14737.c210591036@nixpkgs.nixlore.dev>
In-Reply-To: <14737@nixpkgs.nixlore.dev>
References: <14737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14737#issuecomment-210591036
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"nightly" is an invalid version; you may name the package "vis-nightly" and use the date of the revision (in ISO format) as the version. I believe the guidelines currently require `pkgname-git-year-month-day`.
