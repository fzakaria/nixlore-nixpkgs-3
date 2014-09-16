From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-* and fetch* improvements
Date: Tue, 16 Sep 2014 11:17:16 +0000
Message-ID: <4107.c55728089@nixpkgs.nixlore.dev>
In-Reply-To: <4107@nixpkgs.nixlore.dev>
References: <4107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4107#issuecomment-55728089
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetch\* also shouldn't be disabled since they're giving hints about the right checksum (that might be used to populate sha256sum).

Also, this is not how certificates are supposed to work. If certificate is self signed, you tell git to use correct CA.

See http://stackoverflow.com/questions/9072376/configure-git-to-accept-a-particular-self-signed-server-certificate-for-a-partic
