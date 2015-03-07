From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Sat, 07 Mar 2015 21:46:06 +0000
Message-ID: <3594.c77712215@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-77712215
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `meta.platform` changes should have no practical impact on performance of _evaluation_ (for `nix-env -qa`).
