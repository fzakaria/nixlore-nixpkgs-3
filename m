From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: EC2 Enhanced networking support for official AMIs
Date: Thu, 07 Jul 2016 15:53:37 +0000
Message-ID: <15956.c231122537@nixpkgs.nixlore.dev>
In-Reply-To: <15956@nixpkgs.nixlore.dev>
References: <15956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15956#issuecomment-231122537
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added the driver to the Amazon config: 04eb7492dccb3d314911666fea15a67602c1e422, 3adb769776199ea5e4fe8760fca0e4dca3193fae. Will need to rebuild the AMIs though (and make NixOps enable Enhanced Networking automatically), and add the `ena` driver for `x1` instances.
