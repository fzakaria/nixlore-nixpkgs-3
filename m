From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos docs: show references to packages
Date: Wed, 13 Jan 2016 20:41:01 +0000
Message-ID: <12357.c171426079@nixpkgs.nixlore.dev>
In-Reply-To: <12357@nixpkgs.nixlore.dev>
References: <12357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12357#issuecomment-171426079
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also not a module system expert, but I think `mkDefault` might allow us to write defaults that depend on (functions of) other configuration values. I'm not sure if that works properly in the `mkOption` case, but I might be wrong.
