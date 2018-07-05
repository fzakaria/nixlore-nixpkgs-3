From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: fix build
Date: Thu, 05 Jul 2018 03:11:13 +0000
Message-ID: <43047.c402594894@nixpkgs.nixlore.dev>
In-Reply-To: <43047@nixpkgs.nixlore.dev>
References: <43047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43047#issuecomment-402594894
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have merged #42351, so this PR is no longer necessary. I'd prefer to keep the cmake based build because it appears to be in better shape (no `/usr/local`, no bundled `qscintila`) and it is described in the [building instructions](https://github.com/sqlitebrowser/sqlitebrowser/blob/v3.10.1/BUILDING.md). I'd still appreciate you becoming the maintainer of this package.
