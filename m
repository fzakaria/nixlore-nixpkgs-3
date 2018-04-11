From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 11:11:27 +0000
Message-ID: <38754.c380415173@nixpkgs.nixlore.dev>
In-Reply-To: <38754@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#issuecomment-380415173
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: packages: OK, if it does cause problems for upstream, we should keep the packages by default. Maybe `hydraPlatforms` should be empty, if the CPU:HDD ratio for the package is low.

Re: patch: it would be nice to force Sage to not rebuild everything on its own, so I think it makes sense to include patch (@timokau is currently working on improving Sage packaging)
