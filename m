From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add curlOpts to fetchurl
Date: Wed, 15 May 2013 13:25:32 +0000
Message-ID: <535.c17938021@nixpkgs.nixlore.dev>
In-Reply-To: <535@nixpkgs.nixlore.dev>
References: <535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535#issuecomment-17938021
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If jdk6 needs to be downloaded manually (which it probably does if this cookie hack is needed), see [requireFile](https://github.com/NixOS/nixpkgs/blob/7bbe5823e89bc903dce685aab489335585d28d0b/pkgs/build-support/trivial-builders.nix#L84-L112) for a nice way to handle that.
