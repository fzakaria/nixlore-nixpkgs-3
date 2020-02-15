From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/top-level: attrs -> attrsOf for system.build
Date: Sat, 15 Feb 2020 14:43:20 +0000
Message-ID: <80162.c586596839@nixpkgs.nixlore.dev>
In-Reply-To: <80162@nixpkgs.nixlore.dev>
References: <80162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80162#issuecomment-586596839
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil interesting, indeed `attrsOf` works. But then first patch is justified. If I remove first patch (about filesystems split) and change type to `attrsOf unspecified`, I get infinite recursion.
