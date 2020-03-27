From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gwyddion: 2.48 -> 2.55 (and add options)
Date: Fri, 27 Mar 2020 17:55:05 +0000
Message-ID: <83114.c605161461@nixpkgs.nixlore.dev>
In-Reply-To: <83114@nixpkgs.nixlore.dev>
References: <83114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83114#issuecomment-605161461
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> python27.withPackages (ps: [ps.gwyddion])

`withPackages` will install the packages in the base site-packages, having a list of python modules will just make them appear in PYTHONPATH
