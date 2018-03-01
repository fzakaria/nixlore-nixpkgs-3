From: "lukeadams" <lukeadams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Improve parallels-tools
Date: Thu, 01 Mar 2018 22:57:54 +0000
Message-ID: <34070.c369760503@nixpkgs.nixlore.dev>
In-Reply-To: <34070@nixpkgs.nixlore.dev>
References: <34070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34070#issuecomment-369760503
X-GitHub-Login: lukeadams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be mergeable. I reverted the sha/version changes, and added a package override inline with the other modules.
Libelf commit is necessary for 18.03 building.
