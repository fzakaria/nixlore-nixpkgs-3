From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions.system-monitor: fix this package and upgrade to v33
Date: Sun, 11 Mar 2018 17:33:24 +0000
Message-ID: <36410.c372133167@nixpkgs.nixlore.dev>
In-Reply-To: <36410@nixpkgs.nixlore.dev>
References: <36410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36410#issuecomment-372133167
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use  `patches`  with `substituteAll`:

https://github.com/NixOS/nixpkgs/blob/7c4886d6859f328acd1646bc4e9432dc64419aeb/pkgs/applications/misc/orca/default.nix#L24-L29
