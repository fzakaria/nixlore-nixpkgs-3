From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Fix sysctl option merging
Date: Tue, 22 Apr 2014 17:28:51 +0000
Message-ID: <2283.c41068941@nixpkgs.nixlore.dev>
In-Reply-To: <2283@nixpkgs.nixlore.dev>
References: <2283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2283#issuecomment-41068941
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I think what I did can instead be done in the function lib/types.nix : attrsOf, which would probably make it a bit more generic and work for all "attrsOf «something»", not just "attrsOf «sysctl options»", but I'm not sure...
