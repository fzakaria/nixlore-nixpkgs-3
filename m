From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Sun, 23 Sep 2018 16:50:34 +0000
Message-ID: <47182.c423830282@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-423830282
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea of adding a redistribute boolean attribute to licenses for Hydra.  Where is that checked?  In the meantime I submitted https://github.com/NixOS/nixpkgs/pull/47230, which I think is a no-op cleanup of the existing logic (at least as far as I'm reading it; please correct if mistaken).

EDIT: I found it and will take a look at making the redistribute attribute for distribution: https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/release.nix#L18-L19
