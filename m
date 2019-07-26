From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "unzip: CVE-2019-13232"
Date: Fri, 26 Jul 2019 00:51:46 +0000
Message-ID: <65393.c515267244@nixpkgs.nixlore.dev>
In-Reply-To: <65393@nixpkgs.nixlore.dev>
References: <65393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65393#issuecomment-515267244
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a security standpoint it makes no sense to keep this patch in. The only thing it will do is push people to keep their OS out of date because they literally can't install anything that depends on Lua (or pick your favorite cluster of breakage) otherwise.
