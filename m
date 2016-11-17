From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests: Use a patched QEMU for testing
Date: Thu, 17 Nov 2016 16:54:26 +0000
Message-ID: <20500.c261302434@nixpkgs.nixlore.dev>
In-Reply-To: <20500@nixpkgs.nixlore.dev>
References: <20500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20500#issuecomment-261302434
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the easy solution is _not_ to use user namespaces. I'd prefer not to have to patch qemu (and who knows how many other packages) to work around bugs caused by user namespaces.
