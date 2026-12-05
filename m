From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librdf_raptor2: enable strictDeps, __structuredAttrs, modernize
Date: Sat, 05 Dec 2026 11:24:19 +0000
Message-ID: <595732.rc4810706414@nixpkgs.nixlore.dev>
In-Reply-To: <595732.patch.036280631354@nixpkgs.nixlore.dev>
References: <595732@nixpkgs.nixlore.dev> <595732.patch.036280631354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595732#discussion_r4810706414
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205112419.JxsYTgQ60lLAwd_nJbMi_p5YKjKy7nGd7-4WUbkvmkY@z>

> diff --git a/pkgs/by-name/li/librdf_raptor2/package.nix b/pkgs/by-name/li/librdf_raptor2/package.nix

Maybe use `lib.cmakeBool` here?
