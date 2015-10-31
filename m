From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: skip hsparql checks
Date: Sat, 31 Oct 2015 10:07:04 +0000
Message-ID: <10729.c152719640@nixpkgs.nixlore.dev>
In-Reply-To: <10729@nixpkgs.nixlore.dev>
References: <10729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10729#issuecomment-152719640
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only problem is that hsparql itself fails to build on `0.2.6` (the master version works for me though), so that probably will be hopefully fixed with the next hackage release.
