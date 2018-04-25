From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: disable `doCheck` and `doInstallCheck` where it fails
Date: Wed, 25 Apr 2018 09:25:47 +0000
Message-ID: <39463.c384222433@nixpkgs.nixlore.dev>
In-Reply-To: <39463@nixpkgs.nixlore.dev>
References: <39463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39463#issuecomment-384222433
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, this leads to rebuilds because `mkDerivation` is still not declarative enough. In a perfect world this patch would be a no-op. :(
