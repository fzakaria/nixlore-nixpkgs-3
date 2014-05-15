From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos-rebuild] error: while evaluating the attribute `buildCommand' of the derivation `nixos-14.04.201.2c8f6e0'
Date: Thu, 15 May 2014 02:35:49 +0000
Message-ID: <2639.c43163023@nixpkgs.nixlore.dev>
In-Reply-To: <2639@nixpkgs.nixlore.dev>
References: <2639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2639#issuecomment-43163023
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The user was the error. Check your /etc/nixos/configurations.nix -- if all else fails revert to an old version or delete whatever you were working on previously and then try and rebuild the profile.
