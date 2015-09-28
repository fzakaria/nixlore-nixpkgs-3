From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash: cannot create directory '/nix/store/...-bash-4.3-p42': File exist
Date: Mon, 28 Sep 2015 06:14:59 +0000
Message-ID: <10098.c143649901@nixpkgs.nixlore.dev>
In-Reply-To: <10098@nixpkgs.nixlore.dev>
References: <10098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10098#issuecomment-143649901
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that just garbage collecting and re-building a few times eventually got me past of this error (without changing anything in nixpkgs). Dirty feeling, but I close this for now.
