From: "Shimuuar" <Shimuuar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds use C-specific flags during Fortran builds
Date: Sun, 30 May 2021 20:37:18 +0000
Message-ID: <27218.c851057900@nixpkgs.nixlore.dev>
In-Reply-To: <27218@nixpkgs.nixlore.dev>
References: <27218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27218#issuecomment-851057900
X-GitHub-Login: Shimuuar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue should be reopened. Current state provides absolutely horrible user experience when developing in fortran. Every fortran files gives 3 lines of spurious warnings which drown out legitimate ones. So i think 

> You can always add hardeningDisable = [ "format" ]; to a derivation to disable this.

isn't really a solution since it's not documented anywhere. Where to add it? What will it do? For anyone without understanding of gcc packaging it's an impenetrable mistery
