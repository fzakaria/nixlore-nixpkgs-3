From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord can't open links in Firefox
Date: Thu, 11 Aug 2022 15:24:54 +0000
Message-ID: <78961.c1212142248@nixpkgs.nixlore.dev>
In-Reply-To: <78961@nixpkgs.nixlore.dev>
References: <78961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78961#issuecomment-1212142248
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not just add the correct nss to firefox's LD_LIBRARY_PATH so that it overrides the one from the environment? I did that in https://github.com/NixOS/nixpkgs/pull/182069
