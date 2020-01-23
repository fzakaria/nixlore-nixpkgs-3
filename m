From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] treewide: fix dead urls
Date: Thu, 23 Jan 2020 20:06:23 +0000
Message-ID: <78377.c577852845@nixpkgs.nixlore.dev>
In-Reply-To: <78377@nixpkgs.nixlore.dev>
References: <78377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78377#issuecomment-577852845
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `cernlib` I think we can keep the old address. The 403 error may be a transient server configuration error. If it is really dead, we might move to https://www.zeuthen.desy.de/linear_collider/cernlib/new/cernlib_2005.html or some other port.

Meanwhile I've updated the download url in f4131d260d9f884c83d8b0e394137bf62be96436. Thanks for reporting.
