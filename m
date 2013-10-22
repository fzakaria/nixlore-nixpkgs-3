From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow to specify which package to use
Date: Tue, 22 Oct 2013 02:06:12 +0000
Message-ID: <1099.c26772244@nixpkgs.nixlore.dev>
In-Reply-To: <1099@nixpkgs.nixlore.dev>
References: <1099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1099#issuecomment-26772244
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not at all. I mean if package has enableModuleX=true and you override this 
again with enableModuleX=true, it stays the same derivation with identical 
hash.
