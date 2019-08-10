From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.dask: 1.2.2 -> 2.2.0
Date: Sat, 10 Aug 2019 00:06:28 +0000
Message-ID: <66348.c520099727@nixpkgs.nixlore.dev>
In-Reply-To: <66348@nixpkgs.nixlore.dev>
References: <66348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66348#issuecomment-520099727
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked all the failures you reported against master, and only `python37Packages.intake` is passing there. I'll fix it here then.
