From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kexectools: fix build on i686
Date: Tue, 10 Sep 2019 02:20:44 +0000
Message-ID: <68380.r285875401@nixpkgs.nixlore.dev>
In-Reply-To: <68380@nixpkgs.nixlore.dev>
References: <68380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68380#pullrequestreview-285875401
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this with `nix-env --argstr system i686-linux -iA kexectools` on release-19.09 and confirm that it unbreaks the build.

Reviewed-by: ivan <ivan@users.noreply.github.com>
