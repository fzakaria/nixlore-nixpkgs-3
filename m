From: "wwilson" <wwilson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage can fail when other nix builds are in progress
Date: Wed, 16 Mar 2022 15:27:13 +0000
Message-ID: <75888.c1069256569@nixpkgs.nixlore.dev>
In-Reply-To: <75888@nixpkgs.nixlore.dev>
References: <75888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75888#issuecomment-1069256569
X-GitHub-Login: wwilson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What are the steps to getting this applied globally? We think this is potentially a big source of flakiness in Nix builds, and would prefer not to maintain our own separate cached build of all of nixpkgs.
