From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix builds for pythonPackages.azure-mgmt-*
Date: Sun, 03 Mar 2019 09:26:12 +0000
Message-ID: <52550.c469004539@nixpkgs.nixlore.dev>
In-Reply-To: <52550@nixpkgs.nixlore.dev>
References: <52550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52550#issuecomment-469004539
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

these libraries have been updated in 3a49f9825af 2eb9ded8865 808e5d95b74 9f97782601c 7f80b2fda56

I'll pin the older versions in the nixops package, so that work on https://github.com/NixOS/nixops/issues/1065 can progress independently.
