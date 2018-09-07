From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Deprecate top-level `{build,host,target}Platform` for 18.09
Date: Fri, 07 Sep 2018 10:06:40 +0000
Message-ID: <46146.c419391108@nixpkgs.nixlore.dev>
In-Reply-To: <46146@nixpkgs.nixlore.dev>
References: <46146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46146#issuecomment-419391108
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the build of nixpkgs.tarball from release-combined: https://hydra.nixos.org/build/81003452
