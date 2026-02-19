From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] shared yarnPackages.nix to reduce evaluation overhead
Date: Thu, 19 Feb 2026 18:10:31 +0000
Message-ID: <83499.c3928981751@nixpkgs.nixlore.dev>
In-Reply-To: <83499@nixpkgs.nixlore.dev>
References: <83499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83499#issuecomment-3928981751
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't really apply anymore since we do not use generated yarn package sets in nixpkgs anymore, and any packages still using it should be repackaged or have already been repackaged.
