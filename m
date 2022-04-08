From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgs.lib.cleanSourceFilter doesn't clean .git file (for sub-modules)
Date: Fri, 08 Apr 2022 15:01:28 +0000
Message-ID: <45027.c1092961826@nixpkgs.nixlore.dev>
In-Reply-To: <45027@nixpkgs.nixlore.dev>
References: <45027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45027#issuecomment-1092961826
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the source of `cleanSourceFilter`, I believe this has been fixed.
