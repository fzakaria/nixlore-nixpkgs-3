From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 05 Sep 2018 20:46:07 +0000
Message-ID: <45717.c418875523@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-418875523
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't remove `system` and `stdenv.system`. I can remember those but not `stdenv.buildPlatform.system`. Also, how are these better, and who declared them to be obsolete? Even #45820 seems premature to me.

On deprecation warnings or removals: they're very annoying in out-of-tree modules that have to support multiple Nixpkgs versions.
