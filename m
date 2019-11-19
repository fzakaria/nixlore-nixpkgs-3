From: "ahiaao" <ahiaao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ugarit: fix build by using chicken-4.x
Date: Tue, 19 Nov 2019 05:25:51 +0000
Message-ID: <53854.c555339328@nixpkgs.nixlore.dev>
In-Reply-To: <53854@nixpkgs.nixlore.dev>
References: <53854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53854#issuecomment-555339328
X-GitHub-Login: ahiaao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this and it fixes the build for release-19.09 and master. I also noticed that while building the sql-de-lite egg it complained about how sqlite is missing. This can be fixed by adding the missing input to sql-de-lite in pkgs/tools/backup/ugarit/eggs.nix
