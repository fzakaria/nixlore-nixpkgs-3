From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rewrite RPATH of Vagrant-bundled nokogiri.so to reference $out/opt/vagrant/embedded/lib
Date: Mon, 09 Mar 2015 15:02:24 +0000
Message-ID: <6701.c77869810@nixpkgs.nixlore.dev>
In-Reply-To: <6701@nixpkgs.nixlore.dev>
References: <6701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6701#issuecomment-77869810
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this works more by coincidence than by design. I think the real solution would be building nix packages from source (using bundix?) rather than unpacking the debian package.
