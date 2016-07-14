From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Separate fix-point from config importing hacks and other impurities
Date: Thu, 14 Jul 2016 09:15:24 +0000
Message-ID: <16826.c232611303@nixpkgs.nixlore.dev>
In-Reply-To: <16826@nixpkgs.nixlore.dev>
References: <16826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16826#issuecomment-232611303
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. And why not put impure.nix in pkgs/top-level? With this PR pkgs/ would contain only folders and that lonely file.
