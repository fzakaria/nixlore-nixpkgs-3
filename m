From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsh: 1.4.13 -> 1.5.0
Date: Sun, 21 Apr 2019 23:34:31 +0000
Message-ID: <59430.c485290535@nixpkgs.nixlore.dev>
In-Reply-To: <59430@nixpkgs.nixlore.dev>
References: <59430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59430#issuecomment-485290535
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because deps.nix isn't part of what goes into the source hash.  So always need to manually check and re-generate that manually, at least for now.
