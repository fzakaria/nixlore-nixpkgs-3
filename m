From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove "argsOverride" from linux kernel
Date: Fri, 16 Feb 2018 16:29:47 +0000
Message-ID: <32014.c366285480@nixpkgs.nixlore.dev>
In-Reply-To: <32014@nixpkgs.nixlore.dev>
References: <32014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32014#issuecomment-366285480
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retrospectively, I think this is a bad idea. there is no reason to merge the full "args" attrset into the final derivation. We should really make buildLinux overridable.
