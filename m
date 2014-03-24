From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modernize nixos-generate-config
Date: Mon, 24 Mar 2014 07:57:33 +0000
Message-ID: <1900.c38418996@nixpkgs.nixlore.dev>
In-Reply-To: <1900@nixpkgs.nixlore.dev>
References: <1900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1900#issuecomment-38418996
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 on enabling networkmanager by default. I've never tried it myself, it has no tests, and it's not mentioned anywhere in the manual. And it used to interact badly with the rest of the NixOS network configuration (since it didn't use openresolv), but I think that's been fixed now?
