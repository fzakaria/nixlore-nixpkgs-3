From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix ruby built
Date: Mon, 21 Aug 2017 14:38:54 +0000
Message-ID: <28083.c323760040@nixpkgs.nixlore.dev>
In-Reply-To: <28083@nixpkgs.nixlore.dev>
References: <28083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28083#issuecomment-323760040
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This language feature has been introduced in nix 1.11 https://github.com/NixOS/nix/commit/14080f3e4b9e7c45754b9750424250cadcc066e1
(Nov 2015). If you were using an older version that would explain the issue.

After some point the best upgrade path would be to install a new version of nix and then re-build the system based on that.
