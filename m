From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Deprecate top-level `{build,host,target}Platform` for 18.09
Date: Fri, 07 Sep 2018 14:30:34 +0000
Message-ID: <46146.c419457689@nixpkgs.nixlore.dev>
In-Reply-To: <46146@nixpkgs.nixlore.dev>
References: <46146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46146#issuecomment-419457689
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks and sorry. I'll move them so callPackage can provide them but they aren't at the top level of nix-env and the tarball job to trip on.
