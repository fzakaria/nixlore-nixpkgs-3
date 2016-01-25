From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document policy on `config` options
Date: Mon, 25 Jan 2016 07:47:49 +0000
Message-ID: <12596.c174429721@nixpkgs.nixlore.dev>
In-Reply-To: <12596@nixpkgs.nixlore.dev>
References: <12596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12596#issuecomment-174429721
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can make standard options "discoverable" in the exactly same way by explicitly passing the default value in all-packages.nix. Personally I don't feel strongly about this. So far the options in general have interface more for nixpkgs "developers" than for nixpkgs "users".
