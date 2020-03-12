From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Thu, 12 Mar 2020 16:10:29 +0000
Message-ID: <82353.c598273824@nixpkgs.nixlore.dev>
In-Reply-To: <82353@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#issuecomment-598273824
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bachp `stateVersion` is a NixOS concept/option which should IMHO not influence any attribute in nixpkgs. NixOS configurations and their options depend on nixpkgs but we AFAIK have no precedent for the other direction (other than the explicit `nixpkgs.*` space in NixOS of course).
