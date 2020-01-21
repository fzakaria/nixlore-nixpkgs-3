From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: Enable configuring permissions of home dir
Date: Tue, 21 Jan 2020 11:09:45 +0000
Message-ID: <76552.c576633915@nixpkgs.nixlore.dev>
In-Reply-To: <76552@nixpkgs.nixlore.dev>
References: <76552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76552#issuecomment-576633915
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/78113 (which hardcodes homedirPermissions to 755).

I have not tested the patch in this PR, but reading the diff it looks fine.
