From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix on darwin
Date: Tue, 29 Dec 2015 19:34:12 +0000
Message-ID: <11798.c167861083@nixpkgs.nixlore.dev>
In-Reply-To: <11798@nixpkgs.nixlore.dev>
References: <11798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11798#issuecomment-167861083
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How difficult would it be to have nix store the dependency info of a build that failed due to disallowed dependencies (either because of allowedReferences or circular reference in multiple outputs) somewhere for investigations like this?

The output paths of any failed build remain in the /nix/store (at least for me). You can `grep -R` through them...
