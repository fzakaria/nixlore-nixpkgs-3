From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Sat, 05 Nov 2016 16:45:49 +0000
Message-ID: <20182.c258623649@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-258623649
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO this should be part of `nix-channel` or `nixos-rebuild --upgrade`, and not as login message. If you use `nix-channel --update` to maintain up-to-date system, then you would like to know whether your current nixpkgs is outdated.

If you don't do that, there are lots of chances you don't care about up-to-dateness of yours OS (and don't care about new nixos)
