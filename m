From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix upgrade-nix downgrades nix
Date: Wed, 03 Jun 2020 12:52:52 +0000
Message-ID: <55360.c638176932@nixpkgs.nixlore.dev>
In-Reply-To: <55360@nixpkgs.nixlore.dev>
References: <55360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55360#issuecomment-638176932
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The versions involved in the original issue (which, if I remember correctly, was particularly annoying because 2.2 had a nasty bug which 2.2.1 fixed) are history now.

It looks like the install script will currently install Nix 2.3.5, and `nix upgrade-nix` keeps the same version. I don't know whether the versions are likely to get out of sync again in the future, but I guess we can close this.
