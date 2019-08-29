From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Thu, 29 Aug 2019 02:00:42 +0000
Message-ID: <45003.c525989745@nixpkgs.nixlore.dev>
In-Reply-To: <45003@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#issuecomment-525989745
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good except for the extra checks if `broadcast` exists. Thanks!

That check is necessary for manual IPv6 setup, as IPv6 does not have broadcast addresses.
