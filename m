From: "TerkiKerel" <TerkiKerel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "atom" package changed as "atom-beta" automatically
Date: Tue, 10 Oct 2017 14:40:07 +0000
Message-ID: <30198.c335494936@nixpkgs.nixlore.dev>
In-Reply-To: <30198@nixpkgs.nixlore.dev>
References: <30198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30198#issuecomment-335494936
X-GitHub-Login: TerkiKerel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am executing these commands:

nix-channel --update nixpkgs
nix-env -u '*'
nix-env -i atom

but it still installs atom-beta.

How can I track when the package will update on production?

Thank you
