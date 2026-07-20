From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] docs: Mention more shell functions in `stdenv`
Date: Mon, 20 Jul 2026 09:53:18 +0000
Message-ID: <543787.c5020940935@nixpkgs.nixlore.dev>
In-Reply-To: <543787@nixpkgs.nixlore.dev>
References: <543787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543787#issuecomment-5020940935
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260720095318.GHMLS81kMHXBj28J7BAzC0IcJbTPAjVLuz02vS8XoK4@z>

This is just a preview of the changes I had in mind, but I thought I'd post it here before investing more time.

Essentially I'd like to work through all of `setup.sh` and extract docs into the `nixpkgs` manual for every shell function that doesn't start with an underscore. I'd also add links to other sections where appropriate (e.g. for debugging via the custom exit hook).

Just let me know if there's interest in this. You can merge this MR and I'll get to work in (multiple?) follow-ups.
