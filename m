From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix builds for pythonPackages.azure-mgmt-*
Date: Sun, 10 Mar 2019 20:59:09 +0000
Message-ID: <52550.c471343875@nixpkgs.nixlore.dev>
In-Reply-To: <52550@nixpkgs.nixlore.dev>
References: <52550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52550#issuecomment-471343875
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this doesn't apply anymore, could you rebase?
 
Can do. AFAICT, we don't have any consumers, other than nixops, though.
 
> Does nixops work with the updated packages, or do we need to keep the private ones?

Unfortunately, https://github.com/NixOS/nixops/issues/1065 needs to be resolved first.
