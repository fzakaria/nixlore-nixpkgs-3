From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [documentation] misleading section in the manual
Date: Thu, 22 May 2014 07:47:52 +0000
Message-ID: <2715.c43857882@nixpkgs.nixlore.dev>
In-Reply-To: <2715@nixpkgs.nixlore.dev>
References: <2715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2715#issuecomment-43857882
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's referring to the download on http://nixos.org/nixpkgs/download.html under the "Download" section rather than adding a channel. If you don't specify the path to the nixpkgs-version you've just downloaded (using -f) then nix-env will use the nixpkgs it finds in $NIX_PATH, which points to the version in the channel. So they are two different things. Does that help explain? Can you suggest a way to make this clearer in the manual?
