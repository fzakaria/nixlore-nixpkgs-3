From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add 'host' input parameter to nixos modules and nixpkgs
Date: Fri, 27 Feb 2015 12:21:11 +0000
Message-ID: <6497.c76386646@nixpkgs.nixlore.dev>
In-Reply-To: <6497@nixpkgs.nixlore.dev>
References: <6497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6497#issuecomment-76386646
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I'm wondering why it's doing an imports with extraConfig, instead of adding directly xen-domU.nix to the modules :) That is: `[ (import ../../profiles/xen-domU.nix) cfg.config ]`
