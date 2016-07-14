From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixpkgs.python35Packages.pgcli` can not be installed
Date: Thu, 14 Jul 2016 09:20:07 +0000
Message-ID: <16945.c232612423@nixpkgs.nixlore.dev>
In-Reply-To: <16945@nixpkgs.nixlore.dev>
References: <16945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16945#issuecomment-232612423
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Furthermore, `pgcli` has `disabled = isPy35;`. According to their setup.py 3.5 is not supported.
