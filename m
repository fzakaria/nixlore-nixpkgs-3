From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perl5: 5.22.2 -> 5.22.3
Date: Wed, 19 Apr 2017 07:08:48 +0000
Message-ID: <24832.c295133194@nixpkgs.nixlore.dev>
In-Reply-To: <24832@nixpkgs.nixlore.dev>
References: <24832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24832#issuecomment-295133194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new perl won't configure on darwin as it is, causing a mass failure. Any ideas? http://hydra.nixos.org/build/51761485

EDIT: version-detection seems dangerous, as we intend to support multiple Mac OS versions by a single set of binaries.
