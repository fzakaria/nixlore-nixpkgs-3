From: "dalaing" <dalaing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash: cannot create directory '/nix/store/...-bash-4.3-p42': File exist
Date: Sun, 25 Oct 2015 07:41:29 +0000
Message-ID: <10098.c150898928@nixpkgs.nixlore.dev>
In-Reply-To: <10098@nixpkgs.nixlore.dev>
References: <10098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10098#issuecomment-150898928
X-GitHub-Login: dalaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue for me, even while using `nix-store --realise` and garbage collecting over and over.

I had to blow away all of nix and rebuild everything once I hit this, and then it re-appeared as soon as I built my first haskell project.
