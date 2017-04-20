From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: use pkgsi686Linux for pkgs_i686
Date: Thu, 20 Apr 2017 02:32:41 +0000
Message-ID: <24772.c295554109@nixpkgs.nixlore.dev>
In-Reply-To: <24772@nixpkgs.nixlore.dev>
References: <24772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24772#issuecomment-295554109
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went back to the original change.  The rename trace was getting fired of from various nix-env operations, and I think it was distracting from the purpose of this change anyway.
