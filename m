From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: Fails to build if port 1234 is in use
Date: Wed, 07 Sep 2016 18:44:30 +0000
Message-ID: <18399.c245377978@nixpkgs.nixlore.dev>
In-Reply-To: <18399@nixpkgs.nixlore.dev>
References: <18399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18399#issuecomment-245377978
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And do you run the builds with sandboxing on? IIRC it does use network namespaces. EDIT: beware, sandboxing is still off by default IIRC https://github.com/NixOS/nix/issues/179.
