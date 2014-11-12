From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: root and user got locked
Date: Wed, 12 Nov 2014 09:08:56 +0000
Message-ID: <4955.c62688856@nixpkgs.nixlore.dev>
In-Reply-To: <4955@nixpkgs.nixlore.dev>
References: <4955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4955#issuecomment-62688856
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have `mutableUsers = false`, then you must specify (hashed) passwords in configuration.nix. But I don't think this behaviour has changed...
