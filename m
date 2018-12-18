From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Trilium
Date: Tue, 18 Dec 2018 01:59:38 +0000
Message-ID: <51355.c448068378@nixpkgs.nixlore.dev>
In-Reply-To: <51355@nixpkgs.nixlore.dev>
References: <51355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51355#issuecomment-448068378
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you all! Using some mix of the above efforts (although I may have missed yours @rasendubi , d'oh)-- good news is I managed to get something working!  Largely because in newer versions they restored compat with older glibc :).

Hopefully this can serve as a starting point, LMK if you try it or if there's ways to clean/improve it:

https://github.com/dtzWill/nixpkgs/blob/e6252ffe2cdef612a2607c76c34f639773dc2218/pkgs/applications/office/trilium/default.nix
